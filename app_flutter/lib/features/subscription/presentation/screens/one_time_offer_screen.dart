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
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              gradient: AppTheme.goldGradient,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      AppTheme.primaryColor.withOpacity(0.3),
                                  blurRadius: 18,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.card_giftcard_rounded,
                                size: 32, color: Colors.white),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.errorColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'OFERTA ÚNICA DE BIENVENIDA',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.errorColor,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text.rich(
                            TextSpan(
                              text: 'Antes de irte,\n',
                              children: [
                                TextSpan(
                                  text: percent != null
                                      ? '$percent % de descuento'
                                      : 'una oferta solo para ti',
                                  style: const TextStyle(
                                      color: AppTheme.primaryColor),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Solo verás esta oferta una vez.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 15, color: AppTheme.textSecondary),
                          ),
                          const SizedBox(height: 30),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: double.infinity,
                                padding:
                                    const EdgeInsets.fromLTRB(20, 24, 20, 20),
                                decoration: BoxDecoration(
                                  color: AppTheme.surfaceDark,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      color: AppTheme.primaryColor, width: 2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.primaryColor
                                          .withOpacity(0.12),
                                      blurRadius: 24,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      period?.accessTitle ?? 'Acceso completo',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.baseline,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          if (percent != null) ...[
                                            Text(
                                              reference!.priceString,
                                              style: const TextStyle(
                                                fontSize: 18,
                                                color: AppTheme.textTertiary,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                          ],
                                          Text(
                                            '$price$suffix',
                                            style: const TextStyle(
                                              fontSize: 34,
                                              fontWeight: FontWeight.w800,
                                              color: AppTheme.textPrimary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // De dónde sale el precio tachado: no es
                                    // un precio de la tienda, es una cuenta.
                                    if (reference != null) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        reference.label,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                            fontSize: 11,
                                            color: AppTheme.textTertiary),
                                      ),
                                    ],
                                    if (perMonth != null) ...[
                                      const SizedBox(height: 12),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: AppTheme.primaryColor
                                              .withOpacity(0.1),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          'Equivale a $perMonth al mes',
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: AppTheme.primaryDark,
                                          ),
                                        ),
                                      ),
                                    ],
                                    const Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 16),
                                      child: Divider(
                                          height: 1,
                                          color: AppTheme.surfaceLight),
                                    ),
                                    for (final text in const [
                                      'Chat ilimitado',
                                      'Todos los planes de estudio',
                                      'Tu actividad de cada día',
                                    ])
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 10),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.check_circle,
                                                size: 20,
                                                color: AppTheme.primaryColor),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                text,
                                                style: const TextStyle(
                                                    fontSize: 15,
                                                    color:
                                                        AppTheme.textPrimary),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (percent != null)
                                Positioned(
                                  top: -13,
                                  right: 18,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: AppTheme.errorColor,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'AHORRA $percent %',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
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
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryColor.withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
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
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Aprovechar la oferta',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Icon(Icons.chevron_right_rounded,
                                      color: Colors.white, size: 24),
                                ],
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
