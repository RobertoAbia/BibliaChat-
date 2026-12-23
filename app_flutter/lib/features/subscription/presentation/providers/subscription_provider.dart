import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/services/revenue_cat_service.dart';
import '../utils/paywall_pricing.dart';

// Estado de la suscripción
class SubscriptionState {
  final bool isPremium;
  final bool isLoading;
  final String? error;
  final Offerings? offerings;
  final bool isPurchasing;

  const SubscriptionState({
    this.isPremium = false,
    this.isLoading = true,
    this.error,
    this.offerings,
    this.isPurchasing = false,
  });

  SubscriptionState copyWith({
    bool? isPremium,
    bool? isLoading,
    String? error,
    Offerings? offerings,
    bool? isPurchasing,
  }) {
    return SubscriptionState(
      isPremium: isPremium ?? this.isPremium,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      offerings: offerings ?? this.offerings,
      isPurchasing: isPurchasing ?? this.isPurchasing,
    );
  }
}

// StateNotifier para manejar suscripciones
class SubscriptionNotifier extends StateNotifier<SubscriptionState> {
  final RevenueCatService _revenueCatService;
  StreamSubscription<CustomerInfo>? _customerInfoSubscription;

  SubscriptionNotifier(this._revenueCatService)
      : super(const SubscriptionState()) {
    _init();
  }

  Future<void> _init() async {
    // En web, RevenueCat no está disponible
    if (kIsWeb) {
      state = state.copyWith(isLoading: false);
      return;
    }

    // Leer valor cacheado de SharedPreferences (instantáneo, sin red)
    // isLoading: false inmediatamente — Settings muestra opción sin esperar a RevenueCat
    final prefs = await SharedPreferences.getInstance();
    final cachedPremium =
        prefs.getBool(RevenueCatService.premiumCacheKey) ?? false;
    state = state.copyWith(isPremium: cachedPremium, isLoading: false);

    _customerInfoSubscription = _revenueCatService.customerInfoStream.listen(
      (customerInfo) {
        _updatePremiumStatus(customerInfo);
      },
    );

    // RevenueCat comprueba en background y actualiza si cambió
    _checkPremiumStatus();
    _loadOfferings();
  }

  void _updatePremiumStatus(CustomerInfo customerInfo) {
    final isPremium = customerInfo.entitlements.active
        .containsKey(RevenueCatService.entitlementId);
    state = state.copyWith(isPremium: isPremium);
    // Guardar en cache para siguiente apertura
    _savePremiumCache(isPremium);
  }

  Future<void> _checkPremiumStatus() async {
    // Esperar a que RevenueCat esté listo (init es fire-and-forget en splash)
    for (int i = 0; i < 10; i++) {
      if (_revenueCatService.isAvailable) break;
      await Future.delayed(const Duration(milliseconds: 500));
    }
    final isPremium = await _revenueCatService.checkPremiumStatus();
    if (isPremium == null) {
      // Estado desconocido (sin red / SDK no disponible): conservar el valor
      // cacheado. Persistir false aquí expulsaría a un suscriptor de pago en
      // el hard paywall del splash en el siguiente arranque.
      state = state.copyWith(isLoading: false);
      return;
    }
    state = state.copyWith(isPremium: isPremium, isLoading: false);
    // Guardar en cache para siguiente apertura
    _savePremiumCache(isPremium);
  }

  Future<void> _savePremiumCache(bool isPremium) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(RevenueCatService.premiumCacheKey, isPremium);
  }

  Future<void> _loadOfferings() async {
    // RevenueCat se inicializa fire-and-forget en splash,
    // puede no estar listo cuando se abre el paywall
    for (int i = 0; i < 10; i++) {
      if (_revenueCatService.isAvailable) break;
      await Future.delayed(const Duration(milliseconds: 500));
    }
    final offerings = await _revenueCatService.getOfferings();
    if (offerings != null) {
      state = state.copyWith(offerings: offerings);
    }
  }

  Future<bool> purchasePackage(Package package) async {
    final wasPremium = state.isPremium;
    state = state.copyWith(isPurchasing: true, error: null);

    final planType = BillingPeriod.of(package)?.analyticsLabel ?? 'other';
    // Lo que el paywall pintaba al pulsar (en TestFlight el modo pruebas
    // fuerza la elegibilidad, igual que en la pantalla).
    final withTrial = PaywallPricing.hasFreeTrial(package) &&
        _revenueCatService.trialEligible != false;
    final trialCheck = _revenueCatService.trialCheck;
    AnalyticsService().logPurchaseAttempt(
        planType: planType, withTrial: withTrial, trialCheck: trialCheck);

    final result = await _revenueCatService.purchasePackage(package);

    if (result == true) {
      state = state.copyWith(isPremium: true, isPurchasing: false);
      _savePremiumCache(true);

      // Solo loguear si es una compra nueva (no ya suscrito).
      // El recordatorio de trial se programa en PurchaseSuccessScreen (tras el
      // priming y solo si la compra inició un trial real), no aquí.
      if (!wasPremium) {
        AnalyticsService().logSubscriptionStarted(planType: planType);
        AnalyticsService().setUserProperties(isPremium: true);
      }

      return !wasPremium; // false si ya era premium (no navegar a success)
    } else if (result == null) {
      // User cancelled — no error message
      AnalyticsService().logPurchaseCancelled(
          planType: planType, withTrial: withTrial, trialCheck: trialCheck);
      state = state.copyWith(isPurchasing: false);
      return false;
    } else {
      final errorCode = _revenueCatService.lastPurchaseError;
      AnalyticsService().logPurchaseFailed(
        planType: planType,
        errorCode: errorCode?.name ?? 'sdk_unavailable',
      );
      // Pago pendiente (tarjeta por verificar, "Pedir la compra" de un
      // menor...): no es un fallo, Apple puede completarlo más tarde y
      // RevenueCat activará el premium solo.
      state = state.copyWith(
        isPurchasing: false,
        error: errorCode == PurchasesErrorCode.paymentPendingError
            ? 'Tu compra está pendiente de aprobación. Cuando Apple la '
                'confirme, tendrás acceso completo.'
            : 'No se pudo completar la compra',
      );
      return false;
    }
  }

  Future<bool> restorePurchases() async {
    state = state.copyWith(isLoading: true, error: null);

    final success = await _revenueCatService.restorePurchases();

    if (success) {
      await _checkPremiumStatus();
      // Solo contar como restauración si realmente recuperó el entitlement
      if (state.isPremium) {
        AnalyticsService().logPurchaseRestored();
        AnalyticsService().setUserProperties(isPremium: true);
      }
    } else {
      state = state.copyWith(
        isLoading: false,
        error: 'No se encontraron compras para restaurar',
      );
    }

    state = state.copyWith(isLoading: false);
    return success;
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true);
    await _checkPremiumStatus();
    await _loadOfferings();
  }

  @override
  void dispose() {
    _customerInfoSubscription?.cancel();
    super.dispose();
  }
}

// Provider del servicio
final revenueCatServiceProvider = Provider<RevenueCatService>((ref) {
  return RevenueCatService.instance;
});

// Provider principal de suscripción
final subscriptionProvider =
    StateNotifierProvider<SubscriptionNotifier, SubscriptionState>((ref) {
  final service = ref.watch(revenueCatServiceProvider);
  return SubscriptionNotifier(service);
});

// Provider simple para verificar si es premium
final isPremiumProvider = Provider<bool>((ref) {
  return ref.watch(subscriptionProvider).isPremium;
});

// Provider para obtener offerings
final offeringsProvider = Provider<Offerings?>((ref) {
  return ref.watch(subscriptionProvider).offerings;
});

// Los dos planes (largo y corto) que pinta el paywall, tomados de la oferta
// seleccionada por Remote Config o, en su defecto, de la "Current".
final paywallPlansProvider =
    Provider<({Package? long, Package? short})>((ref) {
  final offerings = ref.watch(offeringsProvider);
  return PaywallPricing.selectPlans(
      RevenueCatService.instance.paywallOffering(offerings));
});

// Planes de los paywalls de fuera del onboarding. Los mismos que el del
// onboarding salvo que Remote Config (`paywall_offering_in_app`) indique
// otra oferta que exista y tenga paquetes.
final paywallInAppPlansProvider =
    Provider<({Package? long, Package? short})>((ref) {
  final id = RemoteConfigService().paywallOfferingInApp;
  final offering =
      id.isEmpty ? null : ref.watch(offeringsProvider)?.getOffering(id);
  if (offering == null || offering.availablePackages.isEmpty) {
    return ref.watch(paywallPlansProvider);
  }
  return PaywallPricing.selectPlans(offering);
});

// Plan rebajado de la oferta única (ver OneTimeOfferScreen): el primer
// paquete de suscripción de la oferta indicada en Remote Config
// (`paywall_oto_offering`). Null = no hay oferta única que enseñar.
final oneTimeOfferPackageProvider = Provider<Package?>((ref) {
  final id = RemoteConfigService().paywallOtoOffering;
  if (id.isEmpty) return null;
  final offering = ref.watch(offeringsProvider)?.getOffering(id);
  return PaywallPricing.selectPlans(offering).long;
});
