import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'meta_ads_service.dart';
import 'remote_config_service.dart';

class RevenueCatService {
  static const String _iosApiKey = 'appl_gZbgVJRKEBpZNBeYWpdisQiQjYw';
  // TODO: Add Android API key when configured in RevenueCat
  static const String _androidApiKey = '';

  static const String entitlementId = 'premium';

  /// Clave de la caché de premium en SharedPreferences (la escribe
  /// SubscriptionNotifier y la lee el splash para el hard paywall).
  static const String premiumCacheKey = 'is_premium';

  static RevenueCatService? _instance;
  bool _isInitialized = false;

  /// Usuario con el que está identificado el SDK (para re-identificar en
  /// logout + nueva sesión sin reiniciar la app).
  String? _currentUserId;

  /// Future del init en vuelo, para que dos llamadas concurrentes (el splash
  /// lo llama desde dos caminos) no hagan doble `Purchases.configure`.
  Future<void>? _initFuture;

  /// Cambios de CustomerInfo (renovaciones, cancelaciones, compras en otro
  /// dispositivo). Respaldado por `Purchases.addCustomerInfoUpdateListener`;
  /// los suscriptores pueden conectarse ANTES de que el SDK inicialice.
  final StreamController<CustomerInfo> _customerInfoController =
      StreamController<CustomerInfo>.broadcast();

  /// Elegibilidad de trial (null = desconocida). Se cachea en memoria y se
  /// persiste en disco para tenerla disponible al instante en cold start.
  bool? _trialEligible;

  /// Clave de la caché de elegibilidad de trial (la lee el splash para
  /// sembrar el paywall-puerta sin parpadeo en cold start).
  static const String trialEligibleCacheKey = 'trial_eligible';

  /// Atributos de cliente pendientes de enviar (si se fijan antes de que el
  /// SDK termine de inicializarse, se envían al acabar `init`).
  final Map<String, String> _pendingAttributes = {};

  RevenueCatService._();

  static RevenueCatService get instance {
    _instance ??= RevenueCatService._();
    return _instance!;
  }

  bool get isAvailable => !kIsWeb && _isInitialized;

  Future<void> init(String supabaseUserId) async {
    // RevenueCat no funciona en web
    if (kIsWeb) {
      debugPrint('RevenueCat: Not available on web');
      return;
    }

    // Si hay un init en vuelo, esperarlo en vez de configurar dos veces.
    if (_initFuture != null) {
      await _initFuture;
    }

    if (_isInitialized) {
      // Ya configurado: si cambió el usuario (logout + nueva sesión en el
      // mismo arranque), re-identificar para no atribuir compras al anterior.
      if (_currentUserId != supabaseUserId) {
        _currentUserId = supabaseUserId;
        await logIn(supabaseUserId);
      }
      return;
    }

    _initFuture = _doInit(supabaseUserId);
    try {
      await _initFuture;
    } finally {
      _initFuture = null;
    }
  }

  Future<void> _doInit(String supabaseUserId) async {
    // Determinar API key según plataforma
    final apiKey = defaultTargetPlatform == TargetPlatform.iOS
        ? _iosApiKey
        : _androidApiKey;

    if (apiKey.isEmpty) {
      debugPrint('RevenueCat: API key not configured for $defaultTargetPlatform');
      return;
    }

    try {
      final configuration = PurchasesConfiguration(apiKey)
        ..appUserID = supabaseUserId;

      await Purchases.configure(configuration);
      _isInitialized = true;
      _currentUserId = supabaseUserId;
      Purchases.addCustomerInfoUpdateListener(_customerInfoController.add);
      debugPrint('RevenueCat: Initialized successfully');
      await _flushPendingAttributes();

      // Apple Search Ads: recolecta el token de AdServices y lo envía a Apple
      // vía RevenueCat (atribución de revenue por keyword/campaña).
      // Solo iOS 14.3+; en Android es no-op. El token solo es fetchable en
      // las primeras ~24h del install.
      try {
        await Purchases.enableAdServicesAttributionTokenCollection();
        debugPrint('RevenueCat: AdServices attribution token collection enabled');
      } catch (e) {
        if (kDebugMode) debugPrint('RevenueCat: AdServices token failed - $e');
      }

      // Meta Ads: vincula fb_anonymous_id + identificadores de dispositivo
      // con RevenueCat para que la integración CAPI atribuya trials/compras.
      await MetaAdsService().syncWithRevenueCat();
    } catch (e) {
      debugPrint('RevenueCat: Init error - $e');
    }
  }

  /// Envía la denominación como atributo de cliente a RevenueCat, para poder
  /// cruzar denominación con ingresos en Charts/Customer Lists. Si el SDK aún
  /// no está listo, se envía al terminar `init`.
  Future<void> setDenomination(String? denomination) async {
    if (denomination == null || denomination.isEmpty) return;
    _pendingAttributes['denomination'] = denomination;
    await _flushPendingAttributes();
  }

  Future<void> _flushPendingAttributes() async {
    if (!isAvailable || _pendingAttributes.isEmpty) return;
    final attrs = Map<String, String>.from(_pendingAttributes);
    try {
      await Purchases.setAttributes(attrs);
      _pendingAttributes.clear();
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat: setAttributes failed - $e');
    }
  }

  /// Días de prueba gratuita que ofrece la oferta del paywall (el mayor de
  /// sus planes): null = aún no se sabe, 0 = la oferta no tiene trial.
  /// Es un dato de la OFERTA, no del usuario; la elegibilidad va aparte.
  int? _offerTrialDays;
  int? get offerTrialDays => _offerTrialDays;

  // ---------------------------------------------------------------------
  // Modo de pruebas (solo builds de TestFlight / debug)
  // ---------------------------------------------------------------------
  // En TestFlight la elegibilidad de trial va atada al Apple ID real del
  // tester y no se puede reiniciar: quien ya lo consumió no puede volver a
  // ver el recorrido "con trial", que es el de casi todos los usuarios
  // nuevos. Este interruptor hace que la app PINTE ese recorrido. No cambia
  // lo que cobra Apple, y en una instalación de la App Store no existe.

  static const String _qaForceTrialKey = 'qa_force_trial';
  bool _qaForceTrial = false;

  static Future<bool> _isTestBuild() async {
    if (kDebugMode) return true;
    try {
      final info = await PackageInfo.fromPlatform();
      return info.installerStore == 'com.apple.testflight';
    } catch (_) {
      return false;
    }
  }

  /// Recupera el interruptor guardado. No-op fuera de TestFlight/debug.
  Future<void> loadQaOverrides() async {
    if (!await _isTestBuild()) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      _qaForceTrial = prefs.getBool(_qaForceTrialKey) ?? false;
    } catch (_) {}
  }

  /// Alterna "simular trial disponible". Devuelve el nuevo estado, o null si
  /// este build no es de pruebas (y entonces no hace nada).
  Future<bool?> toggleQaForceTrial() async {
    if (!await _isTestBuild()) return null;
    _qaForceTrial = !_qaForceTrial;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_qaForceTrialKey, _qaForceTrial);
    } catch (_) {}
    return _qaForceTrial;
  }

  /// Días de prueba gratuita de un paquete, o null si no tiene trial gratuito
  /// (sin oferta introductoria, o con oferta introductoria de pago).
  static int? freeTrialDaysOf(Package? package) {
    final intro = package?.storeProduct.introductoryPrice;
    if (intro == null || intro.price > 0) return null;
    final units = intro.periodNumberOfUnits;
    switch (intro.periodUnit) {
      case PeriodUnit.day:
        return units;
      case PeriodUnit.week:
        return units * 7;
      case PeriodUnit.month:
        return units * 30;
      case PeriodUnit.year:
        return units * 365;
      case PeriodUnit.unknown:
        return null;
    }
  }

  /// Valor cacheado de elegibilidad de trial (null si aún no se ha comprobado).
  /// Permite que el paywall lo lea de forma síncrona en el primer frame.
  bool? get trialEligible => _qaForceTrial ? true : _trialEligible;

  /// De dónde sale [trialEligible], para analytics: 'eligible' / 'ineligible'
  /// (respuesta de Apple en esta sesión), 'unknown' / 'unknown_cached' (Apple
  /// no lo supo decir o falló; sin caché o usando la del disco), 'cached'
  /// (solo el valor del disco), 'not_checked' o 'qa' (modo pruebas).
  /// Sirve para medir cuántas veces el paywall promete una prueba que Apple
  /// podría no conceder.
  String get trialCheck => _qaForceTrial ? 'qa' : _trialCheck;
  String _trialCheck = 'not_checked';

  /// Inyecta un valor persistido (desde SharedPreferences) si aún no se conoce
  /// en esta sesión. Lo usa el splash para el paywall-puerta en cold start.
  void seedTrialEligibility(bool? value) {
    if (value != null && _trialEligible == null) {
      _trialEligible = value;
      _trialCheck = 'cached';
    }
  }

  /// Comprueba si el usuario es elegible para el trial de alguno de los
  /// productos dados (en Apple la elegibilidad es por grupo de suscripción,
  /// así que un solo bool vale para todo el offering).
  ///
  /// - `eligible` en cualquiera → true (se persiste).
  /// - `ineligible` en cualquiera → false (se persiste).
  /// - Solo `unknown` / sin intro / error → no se persiste; devuelve el valor
  ///   cacheado si existe y, si no, true. Ser optimista aquí es seguro: la
  ///   hoja de pago de Apple siempre muestra las condiciones reales antes de
  ///   confirmar, así que no se cobra nada que el usuario no haya visto.
  Future<bool> isEligibleForTrial(List<String> productIds) async {
    if (_qaForceTrial) return true;
    if (!isAvailable || productIds.isEmpty) return _trialEligible ?? true;
    try {
      final result =
          await Purchases.checkTrialOrIntroductoryPriceEligibility(productIds);
      final statuses = productIds.map((id) => result[id]?.status).toList();
      bool? eligible;
      if (statuses
          .contains(IntroEligibilityStatus.introEligibilityStatusEligible)) {
        eligible = true;
      } else if (statuses
          .contains(IntroEligibilityStatus.introEligibilityStatusIneligible)) {
        eligible = false;
      }
      if (eligible != null) {
        _trialEligible = eligible;
        _trialCheck = eligible ? 'eligible' : 'ineligible';
        _persistEligibility(eligible);
        return eligible;
      }
      _trialCheck = _trialEligible != null ? 'unknown_cached' : 'unknown';
      return _trialEligible ?? true;
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat: eligibility check failed - $e');
      _trialCheck = _trialEligible != null ? 'unknown_cached' : 'unknown';
      return _trialEligible ?? true;
    }
  }

  /// Precalienta lo que el onboarding necesita saber del trial ANTES de
  /// llegar al paywall: cuántos días gratis ofrece la oferta seleccionada y
  /// si Apple considera elegible al usuario. Pensado para llamarse varias
  /// pantallas antes del pre-paywall (p.ej. durante "Analizando tus
  /// respuestas"), de modo que allí ya esté todo cacheado y no haya parpadeo.
  /// Fire-and-forget y no-crítico: si falla, el pre-paywall lo repite.
  Future<void> prewarmTrialEligibility() async {
    if (!isAvailable) return;
    if (_trialEligible != null && _offerTrialDays != null) return;
    try {
      final offering = paywallOffering(await getOfferings());
      if (offering == null) return;
      // Mismos planes que pinta el paywall: los dos primeros paquetes de
      // suscripción de la oferta.
      final plans = offering.availablePackages
          .where((p) => p.packageType != PackageType.lifetime)
          .take(2)
          .toList();
      _offerTrialDays = plans
          .map((p) => freeTrialDaysOf(p) ?? 0)
          .fold<int>(0, (a, b) => a > b ? a : b);
      final productIds = plans.map((p) => p.storeProduct.identifier).toList();
      if (productIds.isNotEmpty && _trialEligible == null) {
        await isEligibleForTrial(productIds);
      }
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat: prewarm eligibility failed - $e');
    }
  }

  /// Persiste la elegibilidad en disco (fire-and-forget, no-crítico).
  Future<void> _persistEligibility(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(trialEligibleCacheKey, value);
    } catch (_) {}
  }

  /// Oferta que debe pintar el paywall: la indicada en Remote Config
  /// (`paywall_offering`) si existe y tiene paquetes; si no, la "Current".
  /// Un identificador mal escrito nunca deja el paywall sin planes.
  Offering? paywallOffering(Offerings? offerings) {
    if (offerings == null) return null;
    final id = RemoteConfigService().paywallOffering;
    if (id.isNotEmpty) {
      final selected = offerings.getOffering(id);
      if (selected != null && selected.availablePackages.isNotEmpty) {
        return selected;
      }
    }
    return offerings.current;
  }

  Future<Offerings?> getOfferings() async {
    if (!isAvailable) return null;
    try {
      return await Purchases.getOfferings();
    } catch (e) {
      debugPrint('RevenueCat: getOfferings error - $e');
      return null;
    }
  }

  /// Returns: true = success, false = error, null = user cancelled
  /// Motivo del último fallo de [purchasePackage] (null si no falló).
  PurchasesErrorCode? lastPurchaseError;

  Future<bool?> purchasePackage(Package package) async {
    lastPurchaseError = null;
    if (!isAvailable) return false;
    try {
      await Purchases.purchasePackage(package);
      // Cualquier compra consume la elegibilidad de trial del grupo de
      // suscripción: invalidar la caché para que el paywall no vuelva a
      // prometer "3 días gratis" que Apple ya no concedería.
      _trialEligible = false;
      _persistEligibility(false);
      return true;
    } on PlatformException catch (e) {
      // User cancelled the purchase — not an error
      if (e.code == '1' ||
          e.message?.contains('PURCHASE_CANCELLED') == true ||
          e.message?.contains('userCancelled') == true) {
        debugPrint('RevenueCat: purchase cancelled by user');
        return null;
      }
      lastPurchaseError = PurchasesErrorHelper.getErrorCode(e);
      debugPrint('RevenueCat: purchasePackage error - $e');
      return false;
    } catch (e) {
      lastPurchaseError = PurchasesErrorCode.unknownError;
      debugPrint('RevenueCat: purchasePackage error - $e');
      return false;
    }
  }

  Future<bool> restorePurchases() async {
    if (!isAvailable) return false;
    try {
      final customerInfo = await Purchases.restorePurchases();
      // Mismo motivo que en logIn: no depender de que el listener del SDK
      // notifique — propagar el estado restaurado a los suscriptores ya.
      _customerInfoController.add(customerInfo);
      return true;
    } catch (e) {
      debugPrint('RevenueCat: restorePurchases error - $e');
      return false;
    }
  }

  /// true/false = estado confirmado por RevenueCat; null = NO se pudo saber
  /// (SDK no disponible o error de red). El caller nunca debe tratar null
  /// como "no premium": sobrescribir la caché con false expulsaría a un
  /// suscriptor de pago en el hard paywall del splash.
  Future<bool?> checkPremiumStatus() async {
    if (!isAvailable) return null;
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.active.containsKey(entitlementId);
    } catch (e) {
      debugPrint('RevenueCat: checkPremiumStatus error - $e');
      return null;
    }
  }

  /// Switch RevenueCat to a different user (e.g. after login)
  Future<void> logIn(String userId) async {
    if (!isAvailable) return;
    try {
      final result = await Purchases.logIn(userId);
      // Empujar el CustomerInfo del nuevo usuario al stream a mano: el
      // listener del SDK no siempre notifica tras un logIn, y de este evento
      // depende el auto-pase del paywall-puerta tras iniciar sesión.
      _customerInfoController.add(result.customerInfo);
      debugPrint('RevenueCat: logIn successful for $userId');
    } catch (e) {
      debugPrint('RevenueCat: logIn error - $e');
    }
  }

  Future<CustomerInfo?> getCustomerInfo() async {
    if (!isAvailable) return null;
    try {
      return await Purchases.getCustomerInfo();
    } catch (e) {
      debugPrint('RevenueCat: getCustomerInfo error - $e');
      return null;
    }
  }

  /// Cambios de CustomerInfo en tiempo real. Es seguro suscribirse antes de
  /// `init()`: los eventos empiezan a llegar en cuanto el SDK se configura.
  /// (purchases_flutter 8.x no tiene `customerInfoStream`; esto envuelve
  /// `addCustomerInfoUpdateListener`.)
  Stream<CustomerInfo> get customerInfoStream => _customerInfoController.stream;

  /// Limpia el estado local ligado al usuario (llamar al cerrar sesión o
  /// borrar cuenta) para que la siguiente cuenta en este dispositivo no
  /// herede el premium ni la elegibilidad de trial del usuario anterior.
  Future<void> clearCachedUserState() async {
    _trialEligible = null;
    _trialCheck = 'not_checked';
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(trialEligibleCacheKey);
      await prefs.remove(premiumCacheKey);
    } catch (_) {}
  }
}
