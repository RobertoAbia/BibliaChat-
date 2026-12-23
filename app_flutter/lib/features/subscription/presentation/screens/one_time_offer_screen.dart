import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/route_constants.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../legal/presentation/screens/privacy_policy_screen.dart';
import '../../../legal/presentation/screens/terms_conditions_screen.dart';
import '../providers/subscription_provider.dart';
import '../utils/paywall_pricing.dart';

/// Oferta única: se muestra UNA sola vez, a quien cierra el paywall del
/// onboarding sin comprar. Ofrece el plan de la oferta de RevenueCat indicada
/// en Remote Config (`paywall_oto_offering`), que debe ser un producto más
/// barato que el plan largo del paywall. Precios y descuento salen de los
/// productos reales.
class OneTimeOfferScreen extends ConsumerStatefulWidget {
  const OneTimeOfferScreen({super.key});

  /// true cuando la oferta ya se enseñó en este dispositivo.
  static const String shownKey = 'one_time_offer_shown';

  static const String analyticsSource = 'onboarding_offer';

  @override
  ConsumerState<OneTimeOfferScreen> createState() => _OneTimeOfferScreenState();
}

class _OneTimeOfferScreenState extends ConsumerState<OneTimeOfferScreen> {
  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance()
        .then((prefs) => prefs.setBool(OneTimeOfferScreen.shownKey, true));
    AnalyticsService()
        .logPaywallViewed(source: OneTimeOfferScreen.analyticsSource);
  }

  void _close() {
    AnalyticsService()
        .logPaywallDismissed(source: OneTimeOfferScreen.analyticsSource);
    context.go(RouteConstants.home);
  }

  Future<void> _buy() async {
    final package = ref.read(oneTimeOfferPackageProvider);
    if (package == null) return;
    final success =
        await ref.read(subscriptionProvider.notifier).purchasePackage(package);
    if (success && mounted) {
      context.go('${RouteConstants.purchaseSuccess}?trial=false');
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(subscriptionProvider);
    final offer = ref.watch(oneTimeOfferPackageProvider);
    final plans = ref.watch(paywallPlansProvider);

    // Sin producto (oferta mal configurada o sin red): no hay nada que
    // ofrecer; seguir a la app.
    if (offer == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go(RouteConstants.home);
      });
      return const Scaffold(body: SizedBox.shrink());
    }

    final period = BillingPeriod.of(offer);
    final price = offer.storeProduct.priceString;
    final suffix = period?.unitSuffix ?? '';
    // Descuento frente al plan MENOS ventajoso del paywall principal (el
    // que más cuesta por día), pagado durante el periodo de la oferta.
    final reference = _referenceCost(offer, [plans.long, plans.short]);
    final percent = reference?.percent;
    final perMonth = PaywallPricing.equivalentPrice(offer, BillingPeriod.month);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: Icon(Icons.close,
                      size: 22, color: AppTheme.textTertiary.withOpacity(0.8)),
                  onPressed: state.isPurchasing ? null : _close,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.errorColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'OFERTA ÚNICA DE BIENVENIDA',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        percent != null
                            ? 'Antes de irte: $percent % de descuento'
                            : 'Antes de irte: una oferta solo para ti',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Solo verás esta oferta una vez.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 15, color: AppTheme.textSecondary),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 20),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceDark,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                              color: AppTheme.primaryColor, width: 2),
                        ),
                        child: Column(
                          children: [
                            Text(
                              period?.accessTitle ?? 'Acceso completo',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (percent != null)
                              Text(
                                reference!.priceString,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: AppTheme.textTertiary,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            Text(
                              '$price$suffix',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            if (perMonth != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                'Equivale a $perMonth al mes',
                                style: const TextStyle(
                                    fontSize: 13,
                                    color: AppTheme.textSecondary),
                              ),
                            ],
                            // De dónde sale el precio tachado: no es un
                            // precio de la tienda, es una cuenta.
                            if (reference != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                reference.label,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: AppTheme.textTertiary),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      for (final text in const [
                        'Chat ilimitado',
                        'Todos los planes de estudio',
                        'Tu actividad de cada día',
                      ])
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.check_circle,
                                  size: 18, color: AppTheme.primaryColor),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  text,
                                  style: const TextStyle(
                                      fontSize: 15,
                                      color: AppTheme.textPrimary),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                child: Column(
                  children: [
                    Text(
                      'Se renueva a $price$suffix. Cancela cuando quieras.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 12, color: AppTheme.textSecondary),
                    ),
                    if (state.error != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        state.error!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 13, color: AppTheme.errorColor),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: AppTheme.goldGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ElevatedButton(
                        onPressed: state.isPurchasing ? null : _buy,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          disabledBackgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          minimumSize: Size.zero,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: state.isPurchasing
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2.5),
                              )
                            : const Text(
                                'Aprovechar la oferta',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) =>
                                      const TermsConditionsScreen()),
                            ),
                            child: const Text(
                              'Términos y condiciones',
                              style: TextStyle(
                                  fontSize: 11, color: AppTheme.textTertiary),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text('·',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: AppTheme.textTertiary)),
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
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Lo que costaría el periodo de la oferta con el plan menos ventajoso
  /// del paywall (p. ej. un año pagando el semanal) y el % que ahorra la
  /// oferta frente a eso. Null si no hay con qué comparar o no hay ahorro.
  static ({String priceString, int percent, String label})? _referenceCost(
      Package offer, List<Package?> plans) {
    final offerPeriod = BillingPeriod.of(offer);
    final offerPrice = offer.storeProduct.price;
    if (offerPeriod == null || offerPrice <= 0) return null;
    Package? worst;
    double worstCost = 0;
    for (final plan in plans) {
      final period = BillingPeriod.of(plan);
      if (plan == null || period == null) continue;
      final cost = plan.storeProduct.price * offerPeriod.days / period.days;
      if (cost > worstCost) {
        worst = plan;
        worstCost = cost;
      }
    }
    if (worst == null || worstCost <= offerPrice) return null;
    return (
      priceString: PaywallPricing.formatLike(worstCost, worst.storeProduct),
      percent: ((1 - offerPrice / worstCost) * 100).round(),
      // Ej.: "Frente a 1 año de Acceso Semanal" (el nombre de la tarjeta
      // del paywall).
      label: 'Frente a ${offerPeriod.durationPhrase} de '
          '${BillingPeriod.of(worst)!.accessTitle}',
    );
  }
}
