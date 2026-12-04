import 'package:flutter/material.dart';

import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_theme.dart';

/// Calendario de la prueba gratuita: qué pasa hoy, cuándo llega el aviso y
/// cuándo termina. Los días salen de la duración real del trial.
class TrialTimeline extends StatelessWidget {
  final int trialDays;

  const TrialTimeline({super.key, required this.trialDays});

  @override
  Widget build(BuildContext context) {
    // Día en que llega el aviso de fin de prueba (el de la compra es el 1).
    final reminderDay =
        NotificationService.trialReminderDelayDays(trialDays) + 1;
    return Column(
      children: [
        const _TimelineItem(
          title: 'Hoy',
          subtitle: 'Empiezas con acceso a todo sin pagar nada',
        ),
        // El aviso solo cabe si queda al menos un día entre él y el fin de
        // la prueba.
        if (reminderDay < trialDays)
          _TimelineItem(
            title: 'Día $reminderDay',
            subtitle: 'Te avisamos de que la prueba se acaba',
          ),
        _TimelineItem(
          title: 'Día $trialDays',
          subtitle:
              'Termina la prueba. Si no es para ti, cancelas antes y no pagas',
          isLast: true,
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isLast;

  const _TimelineItem({
    required this.title,
    required this.subtitle,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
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
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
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
