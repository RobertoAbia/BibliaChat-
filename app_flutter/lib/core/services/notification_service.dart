import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'analytics_service.dart';

/// Handler para mensajes en background (debe ser top-level function)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // No necesitamos hacer nada aquí, Firebase muestra la notificación automáticamente
  debugPrint('Background message received: ${message.messageId}');
}

/// Servicio singleton para Firebase Cloud Messaging
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  GoRouter? _router;
  bool _isInitialized = false;
  bool _timezoneInitialized = false;
  String? _currentUserId;

  /// Inicializa el servicio de notificaciones.
  /// Siempre guarda el token FCM (en Android funciona sin permiso).
  /// Para pedir permiso de mostrar notificaciones, llamar requestPermissionIfNeeded().
  Future<void> init(String userId, GoRouter router) async {
    if (kIsWeb) return;

    _router = router;

    // Si ya está inicializado pero cambió el usuario, solo actualizamos el token
    if (_isInitialized && _currentUserId != userId) {
      _currentUserId = userId;

      // Solo donde es seguro sin disparar el prompt nativo (ver paso 3 abajo).
      if (await _canSaveTokenWithoutPrompt()) {
        await _saveToken(userId);
      }
      return;
    }

    if (_isInitialized) {
      return;
    }

    _currentUserId = userId;

    // 1. Configurar handler para mensajes en background
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // 2. Verificar estado de permiso (lectura, NO dispara el prompt nativo)
    final settings = await _messaging.getNotificationSettings();
    final alreadyAuthorized =
        settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;

    // 3. Guardar token FCM solo donde es seguro:
    //  - Android: funciona sin permiso, se guarda siempre.
    //  - iOS: solo si el permiso YA está concedido. En iOS, intentar obtener el
    //    token sin permiso DISPARA el prompt nativo en el arranque (Welcome),
    //    que es justo lo que no queremos. El permiso se pide en el priming
    //    (Home/post-pago) y tras concederlo requestPermissionIfNeeded() guarda
    //    el token.
    if (Platform.isAndroid || alreadyAuthorized) {
      await _saveToken(userId);
    }

    if (alreadyAuthorized) {
      await _setupLocalNotifications();
    }

    // 4. Escuchar cambios de token
    _messaging.onTokenRefresh.listen((newToken) {
      if (_currentUserId != null) {
        _saveTokenToSupabase(newToken, _currentUserId!);
      }
    });

    // 5. Configurar handlers para mensajes (funcionan sin permiso)
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageTap);

    // 6. Verificar si la app se abrió desde una notificación
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _handleMessageTap(initialMessage);
      });
    }

    // 7. Limpiar badge del icono de la app
    clearBadge();

    _isInitialized = true;
    debugPrint('NotificationService initialized for user: $userId');

    // Safety net: reintentar guardado de token después de 15s (APNs puede no
    // estar listo en el primer intento). Solo donde es seguro sin prompt.
    if (Platform.isAndroid || alreadyAuthorized) {
      Future.delayed(const Duration(seconds: 15), () {
        if (_currentUserId != null) {
          _saveToken(_currentUserId!);
        }
      });
    }
  }

  /// Android obtiene el token FCM sin permiso. En iOS, intentar obtenerlo sin
  /// permiso concedido dispara el prompt nativo, así que solo es seguro guardar
  /// el token "temprano" en Android o si iOS ya tiene el permiso.
  Future<bool> _canSaveTokenWithoutPrompt() async {
    if (Platform.isAndroid) return true;
    final settings = await _messaging.getNotificationSettings();
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  /// Pide permiso de notificaciones si aún no lo tiene.
  /// Llamar DESPUÉS de que la UI sea visible (ej: desde HomeScreen).
  Future<void> requestPermissionIfNeeded() async {
    if (kIsWeb || !_isInitialized) return;

    // Verificar estado actual sin mostrar diálogo
    final settings = await _messaging.getNotificationSettings();
    if (settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional) {
      // Ya tiene permiso — asegurar que local notifications están configuradas
      await _setupLocalNotifications();
      // Asegurar que el token está guardado (por si init() falló)
      await _saveToken(_currentUserId!);
      return;
    }

    // Mostrar diálogo del sistema
    final hasPermission = await requestPermission();
    if (hasPermission && _currentUserId != null) {
      await _setupLocalNotifications();
      await _saveToken(_currentUserId!);
    }
  }

  /// Obtiene el token FCM y lo guarda en Supabase.
  /// En iOS, hay que esperar a que APNs token esté disponible antes de llamar getToken().
  Future<void> _saveToken(String userId) async {
    try {
      // En iOS, esperar a que APNs token esté disponible (polling)
      if (Platform.isIOS) {
        String? apnsToken;
        for (int i = 0; i < 10; i++) {
          apnsToken = await _messaging.getAPNSToken();
          if (apnsToken != null) {
            break;
          }
          await Future.delayed(const Duration(seconds: 2));
        }
        if (apnsToken == null) {
          return;
        }
      }

      final token = await _messaging.getToken().timeout(
        const Duration(seconds: 10),
        onTimeout: () => null,
      );
      if (token != null) {
        await _saveTokenToSupabase(token, userId);
      } else {
      }
    } catch (e) {
    }
  }

  /// Solicita permiso para notificaciones
  Future<bool> requestPermission() async {
    if (kIsWeb) return false;

    final settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    final authorized =
        settings.authorizationStatus == AuthorizationStatus.authorized ||
            settings.authorizationStatus == AuthorizationStatus.provisional;

    if (authorized) {
      AnalyticsService().logNotificationPermissionGranted();
      // Fire-and-forget: no bloquear el toggle
      Future.delayed(const Duration(seconds: 5), () async {
        await _setupLocalNotifications();
        if (_currentUserId != null) {
          await _saveToken(_currentUserId!);
        } else {
        }
      });
    } else {
      AnalyticsService().logNotificationPermissionDenied();
    }

    return authorized;
  }

  /// Configura local notifications para mostrar en foreground (Android)
  Future<void> _setupLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) {
        // Manejar tap en notificación local
        final payload = response.payload;
        if (payload != null) {
          _navigateToScreen(payload);
        }
      },
    );

    // Crear canal de notificación para Android
    const channel = AndroidNotificationChannel(
      'biblia_chat_channel',
      'Biblia Chat',
      description: 'Notificaciones de Biblia Chat',
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  /// Guarda el token FCM en Supabase usando función SECURITY DEFINER
  /// (resuelve RLS violation cuando el mismo dispositivo cambia de usuario)
  Future<void> _saveTokenToSupabase(String token, String userId) async {
    try {
      final platform = Platform.isIOS ? 'ios' : 'android';

      await Supabase.instance.client.rpc('register_device_token', params: {
        'p_token': token,
        'p_platform': platform,
      });

    } catch (e) {
      debugPrint('Error saving FCM token: $e');
    }
  }

  /// Maneja mensajes recibidos en foreground
  void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Foreground message: ${message.notification?.title}');

    final notification = message.notification;
    if (notification == null) return;

    // Mostrar notificación local en Android (iOS lo hace automáticamente)
    if (Platform.isAndroid) {
      _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'biblia_chat_channel',
            'Biblia Chat',
            channelDescription: 'Notificaciones de Biblia Chat',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
        ),
        payload: message.data['screen'],
      );
    }
  }

  /// Maneja tap en notificación (app en background o cerrada)
  void _handleMessageTap(RemoteMessage message) {
    debugPrint('Message tap: ${message.data}');
    final screen = message.data['screen'] as String?;
    if (screen != null) {
      AnalyticsService().logNotificationOpened(screen: screen);
      _navigateToScreen(screen);
    }
  }

  /// Navega a la pantalla especificada por el deep link de la notificación
  void _navigateToScreen(String screen) {
    final router = _router;
    if (router == null) return;
    switch (screen) {
      case 'study':
        router.go('/study');
        break;
      case 'chat':
        router.go('/chat');
        break;
      case 'stories':
      default:
        // Las Stories necesitan el gospel cargado (viaja como `extra` de la
        // ruta): aterrizar en Home, donde la card del día las abre.
        router.go('/home');
    }
  }

  static const int _trialReminderId = 9999;

  /// Días tras la compra en que se avisa de que el trial se acaba: cuando
  /// quedan 2 días (o al día siguiente en trials cortos).
  static int trialReminderDelayDays(int trialDays) =>
      trialDays > 3 ? trialDays - 2 : 1;

  /// Programa una notificación local que avisa antes de que termine el trial
  /// (y llegue el primer cobro), según la duración real del trial comprado.
  Future<void> scheduleTrialReminder({int trialDays = 3}) async {
    if (kIsWeb) return;
    final delayDays = trialReminderDelayDays(trialDays);
    final remainingDays = trialDays - delayDays;
    // Trial de 1 día: no queda margen para avisar antes del cobro.
    if (remainingDays < 1) return;

    try {
      // Asegurar que tiene permiso de notificaciones
      final settings = await _messaging.getNotificationSettings();
      final hasPermission =
          settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      if (!hasPermission) {
        // El permiso se pide en el priming (NotificationsPromptService), no aquí.
        // Sin permiso, no programamos (y NO disparamos el prompt nativo).
        debugPrint('Trial reminder: sin permiso de notificaciones, no se programa');
        return;
      }
      await _setupLocalNotifications();

      // Inicializar timezone si no se ha hecho
      if (!_timezoneInitialized) {
        tz.initializeTimeZones();
        _timezoneInitialized = true;
      }

      final scheduledDate =
          tz.TZDateTime.now(tz.local).add(Duration(days: delayDays));

      await _localNotifications.zonedSchedule(
        _trialReminderId,
        '⏰ Tu prueba gratuita termina pronto',
        '${remainingDays == 1 ? 'Queda 1 día' : 'Quedan $remainingDays días'} de tu prueba gratuita. ¡Disfruta de todas las funciones!',
        scheduledDate,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'biblia_chat_channel',
            'Biblia Chat',
            channelDescription: 'Notificaciones de Biblia Chat',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@drawable/ic_notification',
          ),
          iOS: DarwinNotificationDetails(
            sound: 'default',
            badgeNumber: 1,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: null,
        payload: 'home',
      );

      debugPrint('Trial reminder scheduled for: $scheduledDate');
    } catch (e) {
      debugPrint('Error scheduling trial reminder: $e');
    }
  }

  /// Cancela el recordatorio del trial (por si el usuario cancela antes)
  Future<void> cancelTrialReminder() async {
    if (kIsWeb) return;
    try {
      await _localNotifications.cancel(_trialReminderId);
    } catch (e) {
      debugPrint('Error cancelling trial reminder: $e');
    }
  }

  /// Limpia el badge del icono de la app y las notificaciones entregadas.
  /// Sin limpiar las notificaciones del centro, iOS puede mantener el badge.
  Future<void> clearBadge() async {
    try {
      // En iOS, FlutterAppBadger ejecuta UNUserNotificationCenter
      // .requestAuthorization([.badge]) la primera vez → dispararía el prompt
      // nativo de notificaciones en el arranque (Welcome). Solo tocamos el badge
      // si el permiso YA está concedido. En Android no pide permiso.
      if (Platform.isIOS) {
        final settings = await _messaging.getNotificationSettings();
        final authorized =
            settings.authorizationStatus == AuthorizationStatus.authorized ||
                settings.authorizationStatus ==
                    AuthorizationStatus.provisional;
        if (!authorized) return;
      }
      FlutterAppBadger.removeBadge();
    } catch (e) {
      debugPrint('Error clearing badge: $e');
    }
    // Limpiar SOLO las notificaciones ya mostradas del centro.
    // NO usar cancelAll(): también cancela las PROGRAMADAS pendientes — el
    // recordatorio de fin de trial (id 9999) se borraba en cada resume de la
    // app y no llegaba nunca.
    try {
      final active = await _localNotifications.getActiveNotifications();
      for (final notification in active) {
        final id = notification.id;
        if (id != null && id != _trialReminderId) {
          await _localNotifications.cancel(id);
        }
      }
    } catch (_) {
      // Puede fallar si _localNotifications no fue inicializado (sin permiso)
    }
  }

  /// Obtiene el token FCM actual
  Future<String?> getToken() async {
    if (kIsWeb) return null;
    return await _messaging.getToken();
  }

  /// Elimina el token FCM (para logout)
  Future<void> deleteToken() async {
    if (kIsWeb) return;
    await _messaging.deleteToken();
  }
}
