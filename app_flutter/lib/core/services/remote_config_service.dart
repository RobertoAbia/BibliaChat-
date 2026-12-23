import 'dart:async';
import 'dart:convert';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

/// Servicio singleton para Firebase Remote Config.
///
/// Permite cambiar comportamiento sin pasar por revisión de tiendas.
/// Uso actual: ocultar pasos del onboarding mediante la clave
/// `onboarding_hidden_steps` (lista de step_names separados por coma).
class RemoteConfigService {
  static final RemoteConfigService _instance = RemoteConfigService._internal();
  factory RemoteConfigService() => _instance;
  RemoteConfigService._internal();

  /// Clave en Remote Config: step_names a ocultar. Acepta dos formatos:
  ///  - Texto plano separado por coma: `age,gender,reminder`
  ///  - JSON array: `["age","gender","reminder"]`
  /// Vacío = no se oculta nada (default).
  static const String hiddenStepsKey = 'onboarding_hidden_steps';

  /// Si true, antes del paywall se muestra la pantalla aparte que explica
  /// la prueba gratuita. Por defecto false: el paywall ya lleva ese
  /// calendario cuando el plan seleccionado tiene prueba.
  static const String prePaywallEnabledKey = 'pre_paywall_enabled';

  /// Identificador de la oferta (offering) de RevenueCat que pinta el
  /// paywall. Vacío = la marcada como "Current" en RevenueCat. Permite probar
  /// planes y precios nuevos (p.ej. una oferta con plan semanal) sin subir
  /// build: se crea la oferta en RevenueCat y se pone aquí su identificador.
  static const String paywallOfferingKey = 'paywall_offering';

  /// Plan preseleccionado en el paywall: `long` (el de periodo más largo de
  /// la oferta), `short` (el más corto) o `auto` (el plan con trial si el
  /// usuario es elegible, si no el largo). Se aceptan `annual` y `monthly`
  /// como sinónimos de `long` y `short`.
  static const String paywallDefaultPlanKey = 'paywall_default_plan';

  /// Identificador de la oferta de RevenueCat para los paywalls que NO son
  /// el del onboarding (apertura de la app, límite de mensajes, candados,
  /// Ajustes). Vacío = la misma que el onboarding. Sirve para ofrecer la
  /// prueba gratis solo en el onboarding: aquí iría una oferta con
  /// productos sin prueba.
  static const String paywallOfferingInAppKey = 'paywall_offering_in_app';

  /// Identificador de la oferta de RevenueCat con el plan rebajado de la
  /// "oferta única": la pantalla que ve, una sola vez, quien cierra el
  /// paywall del onboarding sin comprar. Vacío = no hay oferta única.
  static const String paywallOtoOfferingKey = 'paywall_oto_offering';

  /// Plan cuya tarjeta va arriba en el paywall: `short` (default: el plan
  /// corto, que suele llevar la prueba gratuita) o `long`. Mismos valores
  /// que `paywall_default_plan`; `monthly`/`annual` valen como sinónimos.
  static const String paywallFirstPlanKey = 'paywall_first_plan';

  /// Si true, el paywall muestra la línea "Por cada nueva suscripción,
  /// donamos 1 $ a niños en Latinoamérica". Default false: encender solo
  /// cuando las donaciones sean reales.
  static const String paywallCharityEnabledKey = 'paywall_charity_enabled';

  /// Si true, el paywall de entrada (tras el onboarding y al abrir la app sin
  /// ser premium) se puede cerrar con una X que aparece a los 3 segundos, y
  /// quien la cierra entra a la app en modo gratis (5 mensajes de chat al
  /// día, etc.). Por defecto true; con false el paywall es obligatorio.
  static const String paywallDismissibleKey = 'paywall_dismissible';

  FirebaseRemoteConfig? _rc;

  /// Valores forzados para tests (clave → valor), con prioridad sobre
  /// Firebase. null en la app real.
  @visibleForTesting
  static Map<String, Object>? debugOverrides;

  String? _string(String key) =>
      debugOverrides?[key] as String? ?? _rc?.getString(key);

  bool? _bool(String key) => debugOverrides?[key] as bool? ?? _rc?.getBool(key);

  /// Inicializa Remote Config. Aplica valores ya cacheados al instante
  /// (`activate`) y lanza el fetch en background para la próxima apertura.
  /// No bloquea con red: en la 1ª instalación se usan los defaults.
  Future<void> init() async {
    if (kIsWeb) return;
    try {
      final rc = FirebaseRemoteConfig.instance;
      await rc.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: const Duration(hours: 1),
      ));
      await rc.setDefaults(const {
        hiddenStepsKey: '',
        prePaywallEnabledKey: false,
        paywallOfferingKey: '',
        paywallOfferingInAppKey: '',
        paywallOtoOfferingKey: '',
        paywallDefaultPlanKey: 'auto',
        paywallFirstPlanKey: 'short',
        paywallCharityEnabledKey: false,
        paywallDismissibleKey: true,
      });
      // Aplica los últimos valores fetchados (cacheados en disco) sin red.
      await rc.activate();
      _rc = rc;

      if (rc.lastFetchStatus == RemoteConfigFetchStatus.noFetchYet) {
        // PRIMERA apertura tras instalar: no hay valores descargados y el
        // onboarding ocurre justo ahora — sin esta espera, la ocultación de
        // pasos nunca aplicaría a usuarios nuevos (que son exactamente a
        // quienes va dirigida). Timeout corto: si no llega, defaults.
        await rc
            .fetchAndActivate()
            .timeout(const Duration(seconds: 4))
            .catchError((_) => false);
      } else {
        // Ya hay valores de una sesión anterior: fetch en background para
        // que la próxima apertura tenga lo último, sin bloquear esta.
        unawaited(rc.fetchAndActivate());
      }
    } catch (_) {
      // No-crítico: si falla, se aplican los defaults (nada oculto).
    }
  }

  /// Conjunto de step_names del onboarding que deben ocultarse.
  /// Tolera tanto JSON array (`["a","b"]`) como lista plana (`a,b`).
  Set<String> get hiddenOnboardingSteps {
    final raw = (_string(hiddenStepsKey) ?? '').trim();
    if (raw.isEmpty) return {};

    // Formato JSON array: ["a","b"]
    if (raw.startsWith('[')) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          return decoded
              .map((e) => e.toString().trim())
              .where((s) => s.isNotEmpty)
              .toSet();
        }
      } catch (_) {
        // JSON malformado → cae al parseo por comas.
      }
    }

    // Formato lista plana: a,b,c
    return raw
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet();
  }

  /// Si se muestra la pantalla previa al paywall (default false).
  bool get prePaywallEnabled => _bool(prePaywallEnabledKey) ?? false;

  /// Identificador de la oferta de RevenueCat a mostrar ('' = Current).
  String get paywallOffering =>
      (_string(paywallOfferingKey) ?? '').trim();

  /// Oferta de los paywalls de fuera del onboarding ('' = la misma).
  String get paywallOfferingInApp =>
      (_string(paywallOfferingInAppKey) ?? '').trim();

  /// Oferta de RevenueCat de la oferta única ('' = desactivada).
  String get paywallOtoOffering =>
      (_string(paywallOtoOfferingKey) ?? '').trim();

  /// Si se muestra la línea benéfica en el paywall (default false).
  bool get paywallCharityEnabled => _bool(paywallCharityEnabledKey) ?? false;

  /// Si el paywall de entrada se puede cerrar (default true).
  bool get paywallDismissible => _bool(paywallDismissibleKey) ?? true;

  /// `long`, `short` o `auto`. Cualquier otro valor se trata como `auto`.
  String get paywallDefaultPlan {
    final raw =
        (_string(paywallDefaultPlanKey) ?? 'auto').trim().toLowerCase();
    if (raw == 'long' || raw == 'annual') return 'long';
    if (raw == 'short' || raw == 'monthly') return 'short';
    return 'auto';
  }

  /// Si el plan largo va encima del corto en el paywall. Solo con
  /// `paywall_first_plan` = `long` (o `annual`); cualquier otro valor deja
  /// el corto arriba.
  bool get paywallLongFirst {
    final raw =
        (_string(paywallFirstPlanKey) ?? 'short').trim().toLowerCase();
    return raw == 'long' || raw == 'annual';
  }
}
