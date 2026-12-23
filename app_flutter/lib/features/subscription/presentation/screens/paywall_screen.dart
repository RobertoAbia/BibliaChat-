import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/route_constants.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/services/revenue_cat_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../legal/presentation/screens/privacy_policy_screen.dart';
import '../../../legal/presentation/screens/terms_conditions_screen.dart';
import '../../../profile/presentation/providers/user_profile_provider.dart';
import '../providers/subscription_provider.dart';
import '../utils/paywall_pricing.dart';
import '../widgets/trial_timeline.dart';
import 'one_time_offer_screen.dart';

class PaywallScreen extends ConsumerStatefulWidget {
  /// Si true, el paywall actúa de puerta (hard paywall): sin botón de cerrar.
  /// Las aperturas contextuales (Ajustes, etc.) lo dejan en false y son cerrables.
  final bool gate;

  /// Origen desde el que se abrió el paywall (para analytics): onboarding,
  /// settings, home, message_limit...
  final String source;

  const PaywallScreen({super.key, this.gate = false, this.source = 'onboarding'});

  /// Última vez (ms) que se mostró el paywall de entrada en este dispositivo.
  static const String gateLastShownKey = 'gate_paywall_last_shown';

  /// Con el paywall cerrable, al abrir la app solo se enseña cada 3 días
  /// (si saliera en cada apertura, quien usa la app a diario en modo gratis
  /// acabaría harto).
  static bool isGateDue(int? lastShownMs, DateTime now) {
    if (lastShownMs == null) return true;
    final last = DateTime.fromMillisecondsSinceEpoch(lastShownMs);
    return now.difference(last) >= const Duration(days: 3);
  }

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

/// Los dos huecos del paywall: el plan de periodo más largo de la oferta y
/// el más corto (anual/mensual, anual/semanal, mensual/semanal...).
enum _Plan { long, short }

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  /// Cita de prueba social. Debe ser una reseña real de la App Store.
  static const String _socialProofQuote = 'Me ayuda a orar cada día';

  _Plan _selected = _Plan.long;
  bool _selectionInitialized = false;
  bool _canClose = false;
  bool _isEligibleForTrial = true; // optimista; se actualiza tras consultar RC
  bool _eligibilityChecked = false;

  /// Los planes no han cargado tras el timeout (sin red, RevenueCat caído o
  /// plataforma sin API key). Muestra error + reintento en vez de precios
  /// inventados, y abre la válvula de escape del gate.
  bool _plansTimedOut = false;

  /// La oferta única ya se enseñó (true hasta leerlo del disco: ante la
  /// duda, no repetirla).
  bool _otoShown = true;
  Timer? _plansTimer;

  void _startPlansTimer() {
    _plansTimer?.cancel();
    _plansTimer = Timer(const Duration(seconds: 12), () {
      if (mounted) setState(() => _plansTimedOut = true);
    });
  }

  void _retryLoadPlans() {
    setState(() => _plansTimedOut = false);
    _startPlansTimer();
    ref.read(subscriptionProvider.notifier).refresh();
  }

  /// Paywall obligatorio: es la puerta de entrada y Remote Config no permite
  /// cerrarla (`paywall_dismissible`). Si es false hay X a los 3 segundos.
  bool get _hardGate =>
      widget.gate && !RemoteConfigService().paywallDismissible;

  void _closePaywall() {
    // La válvula de escape del gate (planes sin cargar) NO es un dismiss
    // real: contarlo ensuciaría el embudo con salidas por fallo de
    // infraestructura indistinguibles de rechazos genuinos
    if (!_hardGate) {
      AnalyticsService().logPaywallDismissed(source: widget.source);
    }
    // Quien cierra el paywall del onboarding ve, una sola vez, la oferta
    // única (si está configurada en Remote Config y su producto ha cargado).
    if (widget.source == 'onboarding' &&
        !_hardGate &&
        !_otoShown &&
        ref.read(oneTimeOfferPackageProvider) != null) {
      context.go(RouteConstants.oneTimeOffer);
      return;
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(RouteConstants.home);
    }
  }

  /// Pantalla mientras cargan los planes (o si no cargan). Nunca precios mock.
  Widget _buildPlansLoadingScaffold(BuildContext context) {
    final showEscape = (!_hardGate || _plansTimedOut) && _canClose;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36),
              child: _plansTimedOut
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.wifi_off_rounded,
                            size: 44, color: AppTheme.textTertiary),
                        const SizedBox(height: 16),
                        Text(
                          'No se pudieron cargar los planes',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppTheme.textPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Comprueba tu conexión e inténtalo de nuevo.',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppTheme.textSecondary,
                                  ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 48,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: AppTheme.goldGradient,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: ElevatedButton(
                              onPressed: _retryLoadPlans,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                minimumSize: Size.zero,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 28),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text(
                                'Reintentar',
                                style: TextStyle(
                                  color: Color(0xFF1A1A2E),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(
                          width: 36,
                          height: 36,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Cargando planes…',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppTheme.textSecondary,
                                  ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniStartTop,
      // Válvula de escape: cerrable siempre fuera del gate; en el gate, solo
      // cuando los planes no cargan (mejor dejar pasar que bloquear la app)
      floatingActionButton: showEscape
          ? Padding(
              padding: const EdgeInsets.only(top: 4),
              child: IconButton(
                icon: Icon(
                  Icons.close,
                  size: 22,
                  color: AppTheme.textTertiary.withOpacity(0.6),
                ),
                onPressed: _closePaywall,
              ),
            )
          : null,
    );
  }

  @override
  void initState() {
    super.initState();
    // Aplicar la elegibilidad cacheada (prewarm en pre-paywall) o sembrada
    // (splash, cold start) DESDE EL PRIMER FRAME, sin esperar a que carguen los
    // precios. Es lo que evita el parpadeo del toggle. Si no hay valor todavía,
    // se mantiene optimista y se resuelve async cuando carguen los offerings.
    final cachedEligible = RevenueCatService.instance.trialEligible;
    if (cachedEligible != null) {
      _isEligibleForTrial = cachedEligible;
      // NO marcar _eligibilityChecked: la caché puede estar obsoleta (p.ej.
      // trial consumido y expirado) — se re-verifica contra RC cuando carguen
      // los paquetes, sin parpadeo porque se parte del valor cacheado.
    }
    AnalyticsService().logPaywallViewed(source: widget.source);
    SharedPreferences.getInstance().then((prefs) {
      if (widget.gate) {
        prefs.setInt(PaywallScreen.gateLastShownKey,
            DateTime.now().millisecondsSinceEpoch);
      }
      _otoShown = prefs.getBool(OneTimeOfferScreen.shownKey) ?? false;
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _canClose = true);
    });
    // Forzar recarga de offerings si no están disponibles
    final offerings = ref.read(subscriptionProvider).offerings;
    if (offerings == null) {
      ref.read(subscriptionProvider.notifier).refresh();
    }
    _startPlansTimer();
    // Si el provider ya sabe que es premium al montar el gate (carrera entre
    // la decisión del splash y la actualización de RevenueCat tras logIn),
    // pasar directo — el ref.listen del build solo ve cambios posteriores.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !widget.gate) return;
      if (ref.read(subscriptionProvider).isPremium) {
        context.go(RouteConstants.home);
      }
    });
  }

  @override
  void dispose() {
    _plansTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkEligibility(List<String> productIds) async {
    final eligible =
        await RevenueCatService.instance.isEligibleForTrial(productIds);
    if (!mounted) return;
    setState(() {
      _isEligibleForTrial = eligible;
      // Sin trial, la mejor oferta es el plan largo (salvo que Remote Config fije
      // un plan concreto).
      if (!eligible && RemoteConfigService().paywallDefaultPlan == 'auto') {
        _selected = _Plan.long;
      }
    });
  }

  /// Selección inicial. Remote Config `paywall_default_plan` manda si vale
  /// `long` o `short`; en `auto`: el plan con trial si el usuario es
  /// elegible (largo preferido), si no el largo.
  void _initSelection(Package? short, Package? long) {
    if (_selectionInitialized || (short == null && long == null)) return;
    _selectionInitialized = true;
    // Nunca seleccionar un plan cuyo paquete no cargó (offerings a medias):
    // dejaría la card "—" seleccionada y el CTA en bucle de reintento
    switch (RemoteConfigService().paywallDefaultPlan) {
      case 'long':
        _selected = long != null ? _Plan.long : _Plan.short;
        return;
      case 'short':
        _selected = short != null ? _Plan.short : _Plan.long;
        return;
    }
    if (_isEligibleForTrial) {
      if (PaywallPricing.hasFreeTrial(long)) {
        _selected = _Plan.long;
        return;
      }
      if (PaywallPricing.hasFreeTrial(short)) {
        _selected = _Plan.short;
        return;
      }
    }
    _selected = long != null ? _Plan.long : _Plan.short;
  }

  @override
  Widget build(BuildContext context) {
    // Auto-pase del gate: tras un login o reinstalación el splash no tiene el
    // caché premium local y manda aquí, pero RevenueCat reconoce al usuario en
    // background (logIn + stream). En cuanto llegue ese estado, entrar a Home
    // sin obligar a descubrir "Restaurar". Se excluyen las transiciones que
    // vienen de una compra (prev.isPurchasing) o restauración explícita
    // (_restoring): esas navegan ellas mismas a purchase-success.
    ref.listen<SubscriptionState>(subscriptionProvider, (prev, next) {
      if (!widget.gate || !mounted) return;
      if (!next.isPremium || (prev?.isPremium ?? false)) return;
      if ((prev?.isPurchasing ?? false) || next.isPurchasing || _restoring) {
        return;
      }
      context.go(RouteConstants.home);
    });

    final subscriptionState = ref.watch(subscriptionProvider);
    final plans = ref.watch(widget.source == 'onboarding'
        ? paywallPlansProvider
        : paywallInAppPlansProvider);
    final shortPackage = plans.short;
    final longPackage = plans.long;
    final shortPeriod = BillingPeriod.of(shortPackage);
    final longPeriod = BillingPeriod.of(longPackage);
    final profile = ref.watch(currentUserProfileProvider).valueOrNull;

    // Sin paquetes cargados NO se pintan precios inventados (los mocks
    // $14.99/$39.99 en USD podían no corresponder al storefront real):
    // pantalla de carga, y tras el timeout error + reintento con válvula de
    // escape incluso en modo gate (si no, con RevenueCat caído o sin API key
    // —Android hoy— la app quedaba bloqueada para siempre).
    if (shortPackage == null && longPackage == null) {
      return _buildPlansLoadingScaffold(context);
    }

    final shortPrice = shortPackage?.storeProduct.priceString ?? '—';
    final longPrice = longPackage?.storeProduct.priceString ?? '—';
    final isPurchasing = subscriptionState.isPurchasing;

    // Resolver elegibilidad de trial cuando los paquetes estén cargados.
    if ((shortPackage != null || longPackage != null) &&
        !_eligibilityChecked) {
      _eligibilityChecked = true;
      final cached = RevenueCatService.instance.trialEligible;
      if (cached != null) {
        // Precargada (pre-paywall) o persistida (cold start) → se aplica en este
        // mismo frame, sin parpadeo.
        _isEligibleForTrial = cached;
      }
      // Verificar SIEMPRE contra RC aunque haya caché: un trial consumido en
      // una suscripción ya expirada dejaría caché true y Apple cobraría al
      // instante pese al copy "3 días gratis". Con caché, el cambio solo se
      // pinta si el valor real difiere.
      final ids = [shortPackage, longPackage]
          .whereType<Package>()
          .map((p) => p.storeProduct.identifier)
          .toList();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkEligibility(ids);
      });
    }
    _initSelection(shortPackage, longPackage);

    // Trial por plan (dato real del producto × elegibilidad del usuario).
    final longTrialDays = _isEligibleForTrial
        ? PaywallPricing.freeTrialDays(longPackage)
        : null;
    final shortTrialDays = _isEligibleForTrial
        ? PaywallPricing.freeTrialDays(shortPackage)
        : null;
    final selectedTrialDays =
        _selected == _Plan.long ? longTrialDays : shortTrialDays;
    final selectedPrice =
        _selected == _Plan.long ? longPrice : shortPrice;
    final selectedSuffix =
        (_selected == _Plan.long ? longPeriod : shortPeriod)?.unitSuffix ?? '';
    final showTrialCopy = selectedTrialDays != null;

    // Oferta introductoria de pago (precio rebajado al empezar): igual que el
    // trial, solo se anuncia a quien Apple considera elegible.
    final longIntro =
        _isEligibleForTrial ? PaywallPricing.paidIntroText(longPackage) : null;
    final shortIntro =
        _isEligibleForTrial ? PaywallPricing.paidIntroText(shortPackage) : null;
    final selectedIntro = _selected == _Plan.long ? longIntro : shortIntro;

    final savingsPct = PaywallPricing.savingsPercent(shortPackage, longPackage);
    // El plan largo se expresa en el periodo del corto (anual frente a semanal
    // → "/sem") para que las dos tarjetas sean comparables; sin plan corto, un
    // anual se expresa al mes.
    final equivalentPeriod = shortPeriod ??
        ((longPeriod?.isYearly ?? false) ? BillingPeriod.month : null);
    final longEquivalent =
        PaywallPricing.equivalentPrice(longPackage, equivalentPeriod);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Contenido scrollable centrado verticalmente: logo, título y
              // features (evita el hueco muerto entre features y planes).
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(minHeight: constraints.maxHeight),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Con X para cerrar, el titular baja para no
                            // quedar debajo de ella.
                            SizedBox(height: _hardGate ? 24 : 48),

                            // La cabecera acompaña al plan seleccionado: con
                            // prueba gratuita explica cómo funciona la prueba;
                            // sin ella, qué incluye la suscripción.
                            ...(selectedTrialDays != null
                                ? _buildTrialIntro(
                                    profile?.name, selectedTrialDays)
                                : _buildPlanIntro(
                                    profile?.name, profile?.motive)),

                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Bloque inferior fijo: planes + microcopy + CTA + footer
              // (pegado al botón para evitar el hueco)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Prueba social — en el bloque fijo: dentro del scroll
                    // quedaba cortada por el límite del área scrolleable en
                    // pantallas pequeñas
                    const SizedBox(height: 12),
                    _buildSocialProof(),
                    // Línea benéfica (Remote Config `paywall_charity_enabled`,
                    // apagada por defecto). Solo debe encenderse cuando las
                    // donaciones sean reales.
                    if (RemoteConfigService().paywallCharityEnabled) ...[
                      const SizedBox(height: 10),
                      // Corazón dentro del texto: con dos renglones, en una
                      // Row se quedaba suelto a la izquierda.
                      const Text.rich(
                        TextSpan(
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Padding(
                                padding: EdgeInsets.only(right: 6),
                                child: Icon(
                                  Icons.favorite,
                                  size: 14,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                            ),
                            TextSpan(
                              text:
                                  'Por cada nueva suscripción, donamos 1 \$ a la educación en valores de niños en Latinoamérica',
                            ),
                          ],
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    // 18: la etiqueta de prueba gratuita sobresale por arriba
                    // de la primera tarjeta y no debe rozar la cita.
                    const SizedBox(height: 18),

                    // Tarjetas de planes: una por paquete de la oferta, con
                    // los textos derivados del periodo real del producto. La
                    // prueba gratuita es una etiqueta sobre la tarjeta que la
                    // tiene; el título siempre dice qué plan es.
                    // Orden según Remote Config `paywall_first_plan`
                    // (default: plan corto arriba).
                    ..._orderCards(
                      longFirst: RemoteConfigService().paywallLongFirst,
                      long: longPackage == null
                          ? null
                          : _buildPlanCard(
                              plan: _Plan.long,
                              title: longPeriod?.accessTitle ?? 'Acceso Premium',
                              subtitle: longIntro != null
                                  ? '$longIntro · Después $longPrice${longPeriod?.unitSuffix ?? ''}'
                                  : '$longPrice${longPeriod?.unitSuffix ?? ''}',
                              priceValue: longEquivalent ?? longPrice,
                              priceUnit: (longEquivalent != null
                                          ? equivalentPeriod
                                          : longPeriod)
                                      ?.unitSuffix ??
                                  '',
                              badge: savingsPct != null
                                  ? 'AHORRA $savingsPct%'
                                  : null,
                              chip: _trialChip(longTrialDays),
                            ),
                      short: shortPackage == null
                          ? null
                          : _buildPlanCard(
                              plan: _Plan.short,
                              title:
                                  shortPeriod?.accessTitle ?? 'Acceso Premium',
                              subtitle: shortIntro != null
                                  ? '$shortIntro · Después $shortPrice${shortPeriod?.unitSuffix ?? ''}'
                                  : null,
                              priceValue: shortPrice,
                              priceUnit: shortPeriod?.unitSuffix ?? '',
                              chip: _trialChip(shortTrialDays),
                            ),
                    ),

                    const SizedBox(height: 14),

                    // Microcopy sobre el botón: condiciones del plan seleccionado.
                    // Altura mínima de dos renglones: este bloque está anclado
                    // al fondo, así que si el texto ocupara un renglón en un
                    // plan y dos en otro, el botón saltaría al cambiar de plan.
                    Container(
                      constraints: const BoxConstraints(minHeight: 34),
                      alignment: Alignment.center,
                      child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 16,
                          color: AppTheme.primaryColor,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            showTrialCopy
                                // Con precio (23 dic 2026): sin él, 9 de cada
                                // 10 cancelaban en la hoja de Apple al ver
                                // el precio por primera vez.
                                ? 'Hoy no se te cobra nada. Después $selectedPrice$selectedSuffix.'
                                : selectedIntro != null
                                    ? '$selectedIntro. Después $selectedPrice$selectedSuffix. Cancela cuando quieras.'
                                    : 'Cancela en cualquier momento, sin compromiso.',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    ),

                    const SizedBox(height: 10),

                    // Error
                    if (subscriptionState.error != null) ...[
                      Text(
                        subscriptionState.error!,
                        style: const TextStyle(
                          color: AppTheme.errorColor,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                    ],

                    // CTA grande
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: isPurchasing
                          ? const Center(
                              child: SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            )
                          : Container(
                              decoration: BoxDecoration(
                                gradient: AppTheme.goldGradient,
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.primaryColor.withOpacity(0.3),
                                    blurRadius: 12,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: () => _handleCTA(
                                  shortPackage,
                                  longPackage,
                                  trialDays: selectedTrialDays,
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 0,
                                  minimumSize: Size.zero,
                                  padding: EdgeInsets.zero,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      showTrialCopy
                                          ? 'Empezar gratis'
                                          : 'Comenzar ahora',
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.chevron_right,
                                        size: 22, color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                    ),

                    const SizedBox(height: 12),

                    // Footer: Términos · Privacidad · Restaurar. FittedBox:
                    // en pantallas estrechas encoge en vez de desbordarse.
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const TermsConditionsScreen()),
                          ),
                          child: const Text(
                            'Términos y condiciones',
                            style: TextStyle(
                                fontSize: 11, color: AppTheme.textTertiary),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            '·',
                            style: TextStyle(
                                fontSize: 11, color: AppTheme.textTertiary),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const PrivacyPolicyScreen()),
                          ),
                          child: const Text(
                            'Política de privacidad',
                            style: TextStyle(
                                fontSize: 11, color: AppTheme.textTertiary),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            '·',
                            style: TextStyle(
                                fontSize: 11, color: AppTheme.textTertiary),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _handleRestore(),
                          child: const Text(
                            'Restaurar',
                            style: TextStyle(
                                fontSize: 11, color: AppTheme.textTertiary),
                          ),
                        ),
                      ],
                    ),
                    ),

                    // Aire inferior: por encima de la barra de inicio en los
                    // iPhone que la tienen; un margen fijo en los que no.
                    SizedBox(
                      height: MediaQuery.of(context).padding.bottom > 0
                          ? MediaQuery.of(context).padding.bottom + 4
                          : 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Botón X flotante — oculto en modo gate (hard paywall: no se puede cerrar)
      floatingActionButtonLocation: FloatingActionButtonLocation.miniStartTop,
      floatingActionButton: _hardGate
          ? null
          : Padding(
        padding: const EdgeInsets.only(top: 4),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _canClose
              ? IconButton(
                  key: const ValueKey('close'),
                  icon: Icon(
                    Icons.close,
                    size: 22,
                    color: AppTheme.textTertiary.withOpacity(0.6),
                  ),
                  onPressed: _closePaywall,
                )
              : SizedBox(
                  key: const ValueKey('loading'),
                  width: 48,
                  height: 48,
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: const Duration(seconds: 3),
                      builder: (context, value, _) {
                        return CircularProgressIndicator(
                          value: value,
                          strokeWidth: 2,
                          color: AppTheme.textTertiary.withOpacity(0.6),
                          backgroundColor: AppTheme.textTertiary.withOpacity(0.15),
                        );
                      },
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  /// Etiqueta de la tarjeta con prueba gratuita ("3 DÍAS GRATIS").
  static String? _trialChip(int? trialDays) {
    if (trialDays == null) return null;
    return trialDays == 1 ? '1 DÍA GRATIS' : '$trialDays DÍAS GRATIS';
  }

  /// Titular según desde dónde se abrió el paywall: recuerda lo que la
  /// persona acaba de intentar hacer. null = titular general (onboarding,
  /// apertura de la app, Ajustes). No usa el nombre, que puede faltar.
  String? get _contextTitle => switch (widget.source) {
        'message_limit' => 'Sigue conversando sin límites',
        'daily_activity' => 'Desbloquea tu actividad de hoy',
        'study_plan' => 'Desbloquea todos los planes de estudio',
        'home' => 'Recupera tus días y tu racha',
        _ => null,
      };

  /// Cabecera cuando el plan seleccionado tiene prueba gratuita: explica en
  /// orden qué pasa hoy, cuándo se avisa y cuándo termina.
  List<Widget> _buildTrialIntro(String? name, int trialDays) {
    final daysLabel = trialDays == 1 ? '1 día' : '$trialDays días';
    final contextTitle = _contextTitle;
    final cleanName = name?.trim();
    final titleStart = (cleanName != null && cleanName.isNotEmpty)
        ? '$cleanName, así funciona tu '
        : 'Así funciona tu ';
    return [
      SizedBox(
        width: double.infinity,
        child: Text.rich(
          TextSpan(
            children: contextTitle != null
                ? [TextSpan(text: contextTitle)]
                : [
                    TextSpan(text: titleStart),
                    TextSpan(
                      text: 'prueba de $daysLabel gratis',
                      style: const TextStyle(color: AppTheme.primaryColor),
                    ),
                  ],
          ),
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            height: 1.2,
          ),
        ),
      ),
      const SizedBox(height: 28),
      TrialTimeline(trialDays: trialDays),
    ];
  }

  /// Cabecera cuando el plan seleccionado no tiene prueba gratuita: título
  /// personalizado + lo que incluye la suscripción.
  List<Widget> _buildPlanIntro(String? name, String? motive) {
    return [
      ..._buildTitle(name, motive),
      const SizedBox(height: 28),
      _buildFeatureItem(
        Icons.chat_bubble_outline_rounded,
        'Chat ilimitado con IA',
        'Habla de tu fe siempre que lo necesites',
      ),
      const SizedBox(height: 18),
      _buildFeatureItem(
        Icons.menu_book_rounded,
        'Planes de estudio personalizados',
        'Crece a tu ritmo, paso a paso',
      ),
      const SizedBox(height: 18),
      _buildFeatureItem(
        Icons.wb_sunny_rounded,
        'Reflexiones y devocionales diarios',
        'Tu momento de paz cada mañana',
      ),
    ];
  }

  /// Título personalizado: "{Nombre}, tu plan de fe está listo" + objetivo.
  /// Si no hay nombre, cae en el título genérico.
  List<Widget> _buildTitle(String? name, String? motive) {
    const titleStyle = TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: AppTheme.textPrimary,
      height: 1.15,
    );
    final cleanName = name?.trim();
    // Centrado, igual que la cabecera de la prueba gratuita.
    Widget centered(String text, TextStyle style) => SizedBox(
          width: double.infinity,
          child: Text(text, textAlign: TextAlign.center, style: style),
        );
    final contextTitle = _contextTitle;
    if (contextTitle != null) return [centered(contextTitle, titleStyle)];
    if (cleanName == null || cleanName.isEmpty) {
      return [centered('No pierdas ni un\nsolo momento de fe', titleStyle)];
    }
    return [
      centered('$cleanName, tu plan\nde fe está listo', titleStyle),
      const SizedBox(height: 10),
      centered(
        'Todo lo que necesitas para ${PaywallPricing.objectivePhrase(motive)}.',
        const TextStyle(
          fontSize: 15,
          color: AppTheme.textSecondary,
          height: 1.3,
        ),
      ),
    ];
  }

  /// Ordena las tarjetas presentes (una oferta puede traer un solo plan).
  List<Widget> _orderCards({
    required bool longFirst,
    required Widget? long,
    required Widget? short,
  }) {
    final cards =
        (longFirst ? [long, short] : [short, long]).whereType<Widget>();
    return [
      for (final (i, card) in cards.indexed) ...[
        // 16: deja aire entre la etiqueta de prueba gratuita (que sobresale
        // por arriba de su tarjeta) y la tarjeta anterior.
        if (i > 0) const SizedBox(height: 16),
        card,
      ],
    ];
  }

  Widget _buildSocialProof() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(
          5,
          (_) => const Icon(Icons.star_rounded, size: 18, color: Color(0xFFF5B301)),
        ),
        const SizedBox(width: 8),
        const Flexible(
          child: Text(
            '«$_socialProofQuote»',
            style: TextStyle(
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: AppTheme.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String subtitle) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: AppTheme.primaryColor, size: 24),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlanCard({
    required _Plan plan,
    required String title,
    String? subtitle,
    required String priceValue,
    String priceUnit = '/mes',
    String? badge,
    String? chip,
  }) {
    final isSelected = _selected == plan;

    final card = GestureDetector(
      onTap: () => setState(() => _selected = plan),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(isSelected ? 14.5 : 16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? AppTheme.primaryColor.withOpacity(0.9)
                : AppTheme.textPrimary.withOpacity(0.12),
            width: isSelected ? 2.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppTheme.errorColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            badge,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Precio protagonista a la derecha
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  priceValue,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
                Text(
                  priceUnit,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    if (chip == null) return card;
    // Etiqueta montada sobre el borde superior derecho de la tarjeta.
    return Stack(
      clipBehavior: Clip.none,
      children: [
        card,
        Positioned(
          top: -11,
          right: 14,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              chip,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _handleCTA(
    Package? shortPackage,
    Package? longPackage, {
    required int? trialDays,
  }) {
    final package =
        _selected == _Plan.long ? longPackage : shortPackage;
    if (package != null) {
      _handlePurchase(package, trialDays: trialDays);
      return;
    }
    // El paquete del plan seleccionado no cargó (caso raro: offerings a
    // medias). Reintentar e informar — NUNCA cerrar en silencio: el usuario
    // acaba de pulsar el CTA de compra con máxima intención de compra.
    ref.read(subscriptionProvider.notifier).refresh();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cargando planes, inténtalo de nuevo en un momento'),
        backgroundColor: Color(0xFF1A2740),
      ),
    );
  }

  /// [trialDays] != null si esta compra inicia un trial real (usuario
  /// elegible + plan con trial). Se captura ANTES de comprar porque después
  /// la elegibilidad siempre da false.
  Future<void> _handlePurchase(Package package,
      {required int? trialDays}) async {
    final success = await ref.read(subscriptionProvider.notifier).purchasePackage(package);
    if (success && mounted) {
      context.go(trialDays != null
          ? '${RouteConstants.purchaseSuccess}?trial=true&days=$trialDays'
          : '${RouteConstants.purchaseSuccess}?trial=false');
    }
  }

  bool _restoring = false;

  Future<void> _handleRestore() async {
    // Guard de taps repetidos: restaurar/comprar en paralelo lanza llamadas
    // concurrentes a RevenueCat y duplica snackbars/navegaciones
    final state = ref.read(subscriptionProvider);
    if (_restoring || state.isPurchasing || state.isLoading) return;
    _restoring = true;
    try {
      await _doRestore();
    } finally {
      _restoring = false;
    }
  }

  Future<void> _doRestore() async {
    await ref.read(subscriptionProvider.notifier).restorePurchases();
    if (!mounted) return;
    final isPremium = ref.read(subscriptionProvider).isPremium;
    if (isPremium) {
      context.go(RouteConstants.purchaseSuccess);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se encontraron compras anteriores'),
          backgroundColor: Color(0xFF1A2740),
        ),
      );
    }
  }
}
