import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/route_constants.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/services/revenue_cat_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../profile/presentation/providers/user_profile_provider.dart';
import '../providers/subscription_provider.dart';
import '../utils/paywall_pricing.dart';

/// Pantalla "trial preview" antes del paywall: título personalizado
/// (nombre + N días gratis + objetivo del onboarding) + timeline del trial +
/// microcopy + CTA. N sale del trial real de la oferta; si la oferta no tiene
/// trial o el usuario no es elegible, la pantalla se salta entera.
class PrePaywallScreen extends ConsumerStatefulWidget {
  const PrePaywallScreen({super.key});

  @override
  ConsumerState<PrePaywallScreen> createState() => _PrePaywallScreenState();
}

class _PrePaywallScreenState extends ConsumerState<PrePaywallScreen> {
  /// true mientras se decide/ejecuta el salto al paywall por falta de trial:
  /// en ese estado se pinta solo el fondo (ni un frame del timeline falso).
  bool _skipping = false;

  /// Días de prueba gratuita que promete la pantalla (los de la oferta real).
  /// null = aún no se sabe: mientras tanto se pinta solo el fondo.
  int? _trialDays;

  @override
  void initState() {
    super.initState();
    // Prewarm: instanciar el provider de suscripción para que RevenueCat empiece
    // a cargar los offerings mientras el usuario lee esta pantalla. Así el paywall
    // aparece con los precios reales al instante, no con placeholders.
    ref.read(subscriptionProvider);
    // Toda esta pantalla es una promesa de días gratis: si la oferta del
    // paywall no tiene trial, o el usuario ya lo consumió, mostrarla sería
    // mentirle (Apple cobraría al instante) — saltar directo al paywall, que
    // pinta el copy real. Ambos datos se precalientan en "Analizando", así
    // que normalmente aquí ya están cacheados.
    final rc = RevenueCatService.instance;
    if (rc.trialEligible == false || rc.offerTrialDays == 0) {
      _skipping = true;
      _logFunnelStep('pre_paywall_skipped');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _continue();
      });
      return;
    }
    _trialDays = rc.offerTrialDays;
    if (_trialDays != null) _logFunnelStep('pre_paywall');
    // Respaldo por si el prewarm del Analizando no terminó o falló, y
    // re-verificación de la elegibilidad.
    _prewarmTrialEligibility();
  }

  /// Esta pantalla es una ruta aparte, fuera de la lista de pasos del
  /// onboarding, así que su bucle de tracking no la ve: sin este evento el
  /// tramo plan_preview → paywall_viewed es un punto ciego del embudo.
  /// step_number fijo (99) porque el nº real depende de los pasos ocultos
  /// por Remote Config; los embudos filtran por step_name.
  void _logFunnelStep(String stepName) {
    AnalyticsService().logOnboardingStep(stepNumber: 99, stepName: stepName);
  }

  Future<void> _prewarmTrialEligibility() async {
    final rc = RevenueCatService.instance;
    await rc.prewarmTrialEligibility();
    if (!mounted) return;
    final days = rc.offerTrialDays;
    // Sin trial confirmado (oferta sin trial, usuario no elegible, o no se
    // pudo saber): la promesa de días gratis sería falsa — pasar al paywall.
    if (rc.trialEligible == false || days == null || days == 0) {
      if (_trialDays == null) _logFunnelStep('pre_paywall_skipped');
      setState(() => _skipping = true);
      _continue();
      return;
    }
    if (_trialDays == null) _logFunnelStep('pre_paywall');
    if (_trialDays != days) setState(() => _trialDays = days);
  }

  void _continue() {
    context.go('${RouteConstants.paywall}?gate=true');
  }

  @override
  Widget build(BuildContext context) {
    // Saltando al paywall, o aún sin saber cuántos días gratis hay: solo el
    // fondo, para no pintar ni un frame de una promesa sin confirmar.
    final trialDays = _trialDays;
    if (_skipping || trialDays == null) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: AppTheme.backgroundGradient,
          ),
        ),
      );
    }

    final profile = ref.watch(currentUserProfileProvider).valueOrNull;
    final name = profile?.name;
    final titleStart = (name != null && name.trim().isNotEmpty)
        ? '${name.trim()}, así funciona tu '
        : 'Así funciona tu ';
    final daysLabel = trialDays == 1 ? '1 día' : '$trialDays días';
    final objective = PaywallPricing.objectivePhrase(profile?.motive);
    // Día en que llega el aviso de fin de prueba (el de la compra es el 1).
    final reminderDay =
        NotificationService.trialReminderDelayDays(trialDays) + 1;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Contenido scrollable
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 40),

                      // Título personalizado
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: titleStart),
                            TextSpan(
                              text: 'prueba de $daysLabel gratis',
                              style:
                                  const TextStyle(color: AppTheme.primaryColor),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                          height: 1.25,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Objetivo que el usuario eligió en el onboarding
                      Text(
                        '$daysLabel para $objective, sin compromiso.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppTheme.textSecondary,
                          height: 1.35,
                        ),
                      ),

                      const SizedBox(height: 36),

                      // Timeline del trial
                      _buildTimelineItem(
                        title: 'Hoy',
                        subtitle: 'Empiezas con acceso a todo',
                        isLast: false,
                      ),
                      // El aviso solo cabe si queda al menos un día entre
                      // él y el fin de la prueba.
                      if (reminderDay < trialDays)
                        _buildTimelineItem(
                          title: 'Día $reminderDay',
                          subtitle: 'Te avisamos de que la prueba se acaba',
                          isLast: false,
                        ),
                      _buildTimelineItem(
                        title: 'Día $trialDays',
                        subtitle:
                            'Termina la prueba. Si no es para ti, cancelas antes y no pagas',
                        isLast: true,
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // Microcopy: hoy no pagas nada
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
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
                        'Hoy no se te cobra nada.',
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

              const SizedBox(height: 12),

              // CTA
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: Container(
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
                      onPressed: _continue,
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
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Empezar mi prueba',
                              maxLines: 1,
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
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem({
    required String title,
    required String subtitle,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Círculo + conector vertical
          Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  gradient: AppTheme.goldGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, size: 20, color: Colors.white),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppTheme.primaryColor.withOpacity(0.25),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          // Texto
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
