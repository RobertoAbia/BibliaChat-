import 'dart:io';

import 'package:biblia_chat/core/services/revenue_cat_service.dart';
import 'package:biblia_chat/features/profile/domain/entities/user_profile.dart';
import 'package:biblia_chat/features/profile/presentation/providers/user_profile_provider.dart';
import 'package:biblia_chat/features/subscription/presentation/providers/subscription_provider.dart';
import 'package:biblia_chat/features/subscription/presentation/screens/paywall_screen.dart';
import 'package:firebase_core/firebase_core.dart';
// ignore: depend_on_referenced_packages
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Dibuja el paywall real con planes simulados y falla si algo se desborda.
/// Usa Roboto (la tipografía de pruebas por defecto es el doble de ancha que
/// una real y daría falsos desbordamientos).

Package _pkg(
  String id,
  PackageType type,
  double price,
  String priceString,
  String period, {
  IntroductoryPrice? intro,
}) {
  return Package(
    id,
    type,
    StoreProduct(id, '', id, price, priceString, 'EUR',
        subscriptionPeriod: period, introductoryPrice: intro),
    const PresentedOfferingContext('test', null, null),
  );
}

const _freeTrial3d =
    IntroductoryPrice(0, '0,00 €', 'P3D', 1, PeriodUnit.day, 3);

final _annual = _pkg('annual', PackageType.annual, 44.99, '44,99 €', 'P1Y');
final _monthlyWithTrial = _pkg(
    'monthly', PackageType.monthly, 17.99, '17,99 €', 'P1M',
    intro: _freeTrial3d);
final _weeklyPaidIntro = _pkg(
    'weekly', PackageType.weekly, 4.99, '4,99 €', 'P1W',
    intro: const IntroductoryPrice(
        0.99, '0,99 €', 'P1W', 1, PeriodUnit.week, 1));

/// Suscripción sin RevenueCat: el paywall pide recargar ofertas al montarse
/// y aquí los planes llegan simulados por `paywallPlansProvider`.
class _FakeSubscriptionNotifier extends SubscriptionNotifier {
  _FakeSubscriptionNotifier() : super(RevenueCatService.instance);

  @override
  Future<void> refresh() async {}
}

Future<void> _loadRoboto() async {
  final dir = '${Platform.environment['FLUTTER_ROOT']}'
      '/bin/cache/artifacts/material_fonts';
  final loader = FontLoader('Roboto');
  for (final f in ['roboto-regular.ttf', 'roboto-medium.ttf', 'roboto-bold.ttf']) {
    final bytes = File('$dir/$f').readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

Future<void> _pumpPaywall(
  WidgetTester tester, {
  required Size size,
  required ({Package? long, Package? short}) plans,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final now = DateTime(2026);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        paywallPlansProvider.overrideWithValue(plans),
        subscriptionProvider.overrideWith((ref) => _FakeSubscriptionNotifier()),
        currentUserProfileProvider.overrideWith(
          (ref) async => UserProfile(
            userId: 'u',
            name: 'Maximiliano',
            motive: 'difficult_moment',
            createdAt: now,
            updatedAt: now,
          ),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Roboto'),
        home: const PaywallScreen(gate: true),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _dispose(WidgetTester tester) async {
  // Dejar vencer los temporizadores del paywall (3 s y 12 s) antes de cerrar.
  await tester.pump(const Duration(seconds: 13));
  await tester.pumpWidget(const SizedBox());
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/firebase_analytics'),
      (_) async => null,
    );
    SharedPreferences.setMockInitialValues({});
    await _loadRoboto();
  });

  const sizes = {
    'iPhone SE 1ª gen (320x568)': Size(320, 568),
    'iPhone SE 2ª/3ª gen (375x667)': Size(375, 667),
    'iPhone 15 (393x852)': Size(393, 852),
  };

  for (final entry in sizes.entries) {
    testWidgets('anual + mensual con prueba gratis · ${entry.key}',
        (tester) async {
      await _pumpPaywall(tester,
          size: entry.value, plans: (long: _annual, short: _monthlyWithTrial));

      // Por defecto se selecciona el plan con prueba: cabecera de prueba.
      expect(find.textContaining('así funciona tu'), findsOneWidget);
      expect(find.text('3 DÍAS GRATIS'), findsOneWidget);
      expect(find.text('Acceso Mensual'), findsOneWidget);
      expect(find.text('Acceso Anual'), findsOneWidget);
      expect(find.text('Empezar gratis'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Al elegir el anual (sin prueba) la cabecera pasa a los beneficios.
      await tester.tap(find.text('Acceso Anual'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Chat ilimitado con IA'), findsOneWidget);
      expect(find.text('Comenzar ahora'), findsOneWidget);
      expect(find.textContaining('así funciona tu'), findsNothing);
      expect(tester.takeException(), isNull);

      await _dispose(tester);
    });

    testWidgets('anual + semanal con precio rebajado · ${entry.key}',
        (tester) async {
      await _pumpPaywall(tester,
          size: entry.value, plans: (long: _annual, short: _weeklyPaidIntro));
      expect(find.text('Acceso Semanal'), findsOneWidget);
      expect(find.textContaining('0,99 € la primera semana'), findsWidgets);
      expect(find.textContaining('DÍAS GRATIS'), findsNothing);
      expect(tester.takeException(), isNull);
      await _dispose(tester);
    });

    testWidgets('oferta con un solo plan · ${entry.key}', (tester) async {
      await _pumpPaywall(tester,
          size: entry.value, plans: (long: _annual, short: null));
      expect(find.text('Acceso Anual'), findsOneWidget);
      expect(find.text('Comenzar ahora'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await _dispose(tester);
    });
  }
}
