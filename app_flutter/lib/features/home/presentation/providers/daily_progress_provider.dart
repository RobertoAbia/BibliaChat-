import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/providers/story_viewed_provider.dart';
import '../../../profile/presentation/providers/user_profile_provider.dart';
import '../../../subscription/presentation/providers/subscription_provider.dart';
import '../../data/datasources/daily_activity_remote_datasource.dart';

/// Provider para el datasource de actividad diaria.
final dailyActivityDatasourceProvider = Provider<DailyActivityRemoteDatasource>(
  (ref) => DailyActivityRemoteDatasource(Supabase.instance.client),
);

/// Reflexiones que hay que ver para completar el día. La tercera ("Para
/// hoy") es solo para premium, así que en modo gratis el día se completa (y
/// la racha sube) con las dos primeras.
final requiredSlidesProvider =
    Provider<int>((ref) => ref.watch(isPremiumProvider) ? 3 : 2);

/// Provider del progreso de hoy (0-100) basado en slides vistos.
/// Premium: 0 / 33 / 67 / 100 %. Gratis: 0 / 50 / 100 %.
final todayProgressProvider = Provider<int>((ref) {
  final viewedSlidesAsync = ref.watch(viewedSlidesProvider);
  final viewedSlides = viewedSlidesAsync.valueOrNull ?? <int>{};
  final required = ref.watch(requiredSlidesProvider);
  return (viewedSlides.length / required * 100).round().clamp(0, 100);
});

/// Provider de la racha actual (días consecutivos completados) desde Supabase.
final streakDaysProvider = FutureProvider<int>((ref) async {
  ref.watch(currentUserIdProvider); // Invalidar al cambiar usuario
  final datasource = ref.watch(dailyActivityDatasourceProvider);
  return await datasource.getStreakDays();
});

/// Provider de estado mutable para la racha (permite updates optimistas).
/// Cuando es null, se usa el valor de Supabase.
final streakDaysStateProvider = StateProvider<int?>((ref) => null);

/// Provider combinado: usa el estado optimista si existe, sino el de Supabase.
/// Este es el que debe usar la UI para mostrar la racha.
final streakDaysDisplayProvider = Provider<int>((ref) {
  final optimisticStreak = ref.watch(streakDaysStateProvider);
  if (optimisticStreak != null) return optimisticStreak;

  final asyncStreak = ref.watch(streakDaysProvider);
  return asyncStreak.valueOrNull ?? 0;
});

/// Provider para verificar si hoy ya está completado.
final isTodayCompletedProvider = FutureProvider<bool>((ref) async {
  ref.watch(currentUserIdProvider); // Invalidar al cambiar usuario
  final datasource = ref.watch(dailyActivityDatasourceProvider);
  return await datasource.isTodayCompleted();
});

/// Trigger para refrescar weekCompletionProvider.
final weekCompletionRefreshProvider = StateProvider<int>((ref) => 0);

/// Provider que retorna las fechas completadas de la semana actual (Lun-Dom).
/// Formato: Set<String> con fechas YYYY-MM-DD.
final weekCompletionProvider = FutureProvider<Set<String>>((ref) async {
  ref.watch(currentUserIdProvider); // Invalidar al cambiar usuario
  ref.watch(weekCompletionRefreshProvider); // Trigger de refresco manual
  final datasource = ref.watch(dailyActivityDatasourceProvider);

  final now = DateTime.now();
  // Aritmética de calendario, inmune al cambio de hora (DST)
  final weekStart =
      DateTime(now.year, now.month, now.day - (now.weekday - 1)); // Lunes
  final weekEnd =
      DateTime(weekStart.year, weekStart.month, weekStart.day + 6); // Domingo

  return await datasource.getCompletedDatesInRange(weekStart, weekEnd);
});

/// Función para marcar el día como completado cuando progreso = 100%.
/// Retorna true si se marcó exitosamente (primera vez), false si ya estaba completado.
/// Usa Optimistic UI para actualizar la racha instantáneamente.
Future<bool> markDayAsCompleted(WidgetRef ref) async {
  // Verificar primero si ya está completado
  final isAlreadyCompleted = await ref.read(isTodayCompletedProvider.future);
  if (isAlreadyCompleted) return false;

  // OPTIMISTIC UPDATE: Incrementar racha inmediatamente en la UI
  final currentStreak = ref.read(streakDaysDisplayProvider);
  ref.read(streakDaysStateProvider.notifier).state = currentStreak + 1;

  // Marcar como completado en Supabase (en background)
  final datasource = ref.read(dailyActivityDatasourceProvider);
  try {
    await datasource.markDayCompleted('stories');
  } catch (_) {
    // Revertir el optimista: el día NO quedó marcado (sin red, etc.).
    // Sin esto la racha mostraba +1 fantasma hasta reiniciar la app.
    ref.read(streakDaysStateProvider.notifier).state = null;
    return false;
  }

  // Refrescar desde Supabase
  ref.invalidate(streakDaysProvider);
  ref.invalidate(isTodayCompletedProvider);
  ref.invalidate(weekCompletionProvider);

  // Esperar a que streakDaysProvider termine de cargar antes de limpiar estado optimista
  // Esto evita la race condition donde el timeout fijo de 500ms no era suficiente
  try {
    final newStreak = await ref.read(streakDaysProvider.future);
    // Enviar notificación especial al completar primera semana
    if (newStreak == 7) {
      _sendWeekCompletedNotification();
    }
  } finally {
    // Limpiar SIEMPRE el estado optimista, también si la recarga falla
    ref.read(streakDaysStateProvider.notifier).state = null;
  }

  return true;
}

/// Marcar una fecha pasada como completada (después de ver 3 Stories de ese día).
/// Retorna true si se marcó exitosamente, false si ya estaba completado.
Future<bool> markPastDateAsCompleted(WidgetRef ref, DateTime date) async {
  final datasource = ref.read(dailyActivityDatasourceProvider);
  final dateStr = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  // Verificar si ya está completado
  final completedDates = ref.read(weekCompletionProvider).valueOrNull ?? <String>{};
  if (completedDates.contains(dateStr)) return false;

  // Marcar en Supabase
  await datasource.markDateCompleted(date, 'stories_past');

  // Refrescar providers
  ref.invalidate(weekCompletionProvider);
  ref.invalidate(streakDaysProvider);
  ref.invalidate(isTodayCompletedProvider);

  // Esperar a que la racha se recalcule
  await ref.read(streakDaysProvider.future);

  return true;
}

/// Envía notificación push celebrando la primera semana completada
Future<void> _sendWeekCompletedNotification() async {
  try {
    final supabase = Supabase.instance.client;
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    await supabase.functions.invoke('send-notification', body: {
      'user_id': userId,
      'title': '🎉 ¡Una semana seguida!',
      'body': 'Felicidades, has mantenido tu racha durante 7 días',
      'data': {'screen': 'home'},
    });

    debugPrint('Week completed notification sent');
  } catch (e) {
    debugPrint('Error sending week completed notification: $e');
  }
}
