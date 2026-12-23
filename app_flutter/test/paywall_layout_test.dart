import 'dart:io';

import 'package:biblia_chat/core/services/remote_config_service.dart';
import 'package:biblia_chat/core/services/revenue_cat_service.dart';
import 'package:biblia_chat/features/profile/domain/entities/user_profile.dart';
import 'package:biblia_chat/features/profile/presentation/providers/user_profile_provider.dart';
import 'package:biblia_chat/features/subscription/presentation/providers/subscription_provider.dart';
import 'package:biblia_chat/features/subscription/presentation/screens/one_time_offer_screen.dart';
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
  String source = 'onboarding',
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
        home: PaywallScreen(gate: true, source: source),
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

  group('Configuración desde Remote Config', () {
    const size = Size(393, 852);
    final plans = (long: _annual, short: _monthlyWithTrial);

    tearDown(() async {
      RemoteConfigService.debugOverrides = null;
      await RevenueCatService.instance.clearCachedUserState();
    });

    double top(WidgetTester tester, String text) =>
        tester.getTopLeft(find.text(text)).dy;

    testWidgets('el botón no se mueve al cambiar de plan', (tester) async {
      // 320 px: el texto de condiciones de la prueba ocupa dos renglones y el
      // del plan sin prueba, uno.
      await _pumpPaywall(tester, size: const Size(320, 568), plans: plans);
      final withTrial = tester.getTopLeft(find.text('Empezar gratis')).dy;
      await tester.tap(find.text('Acceso Anual'));
      await tester.pump(const Duration(milliseconds: 400));
      final withoutTrial = tester.getTopLeft(find.text('Comenzar ahora')).dy;
      expect(withoutTrial, withTrial);
      await _dispose(tester);
    });

    testWidgets('el texto de condiciones va sobre el botón en los dos planes',
        (tester) async {
      await _pumpPaywall(tester, size: size, plans: plans);
      expect(
        tester.getBottomLeft(find.textContaining('Hoy no se te cobra nada')).dy,
        lessThan(tester.getTopLeft(find.text('Empezar gratis')).dy),
      );
      await tester.tap(find.text('Acceso Anual'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(
        tester.getBottomLeft(find.textContaining('Cancela en cualquier')).dy,
        lessThan(tester.getTopLeft(find.text('Comenzar ahora')).dy),
      );
      await _dispose(tester);
    });

    testWidgets('con prueba, la frase sobre el botón dice el precio',
        (tester) async {
      // Sin el precio aquí, la hoja de Apple es la primera en enseñarlo y
      // 9 de cada 10 cancelaban (GA4, 6-22 dic 2026).
      await _pumpPaywall(tester, size: size, plans: plans);
      expect(
        find.text('Hoy no se te cobra nada. Después 17,99 €/mes.'),
        findsOneWidget,
      );
      await _dispose(tester);
    });

    testWidgets('los dos primeros pasos del calendario caben en un renglón',
        (tester) async {
      // 375 px: iPhone SE 2ª/3ª y mini. El último paso ya ocupa dos renglones;
      // si otro pasa también a dos, el calendario crece y el último queda
      // tapado por la prueba social (visto en TestFlight, build 55).
      await _pumpPaywall(tester, size: const Size(375, 667), plans: plans);
      for (final text in [
        'Acceso a todo, sin pagar nada',
        'Te avisamos de que la prueba se acaba',
      ]) {
        expect(tester.getSize(find.text(text)).height, lessThan(24),
            reason: '"$text" ocupa más de un renglón');
      }
      await _dispose(tester);
    });

    testWidgets('paywall_dismissible=false: el paywall de entrada no se cierra',
        (tester) async {
      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallDismissibleKey: false,
      };
      await _pumpPaywall(tester, size: size, plans: plans);
      await tester.pump(const Duration(seconds: 4));
      expect(find.byIcon(Icons.close), findsNothing);
      await _dispose(tester);
    });

    testWidgets('por defecto el paywall de entrada muestra la X a los 3 segundos',
        (tester) async {
      await _pumpPaywall(tester, size: size, plans: plans);
      expect(find.byIcon(Icons.close), findsNothing);
      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byIcon(Icons.close), findsOneWidget);
      await _dispose(tester);
    });

    for (final entry in {
      'message_limit': 'Sigue conversando sin límites',
      'daily_activity': 'Desbloquea tu actividad de hoy',
      'study_plan': 'Desbloquea todos los planes de estudio',
      'home': 'Recupera tus días y tu racha',
    }.entries) {
      testWidgets('titular propio al abrirse desde ${entry.key} (320 px)',
          (tester) async {
        // 320 px: el más estrecho; no debe desbordar con ningún titular.
        await _pumpPaywall(tester,
            size: const Size(320, 568), plans: plans, source: entry.key);
        expect(find.textContaining(entry.value), findsOneWidget);
        expect(find.textContaining('así funciona tu'), findsNothing);
        await tester.tap(find.text('Acceso Anual'));
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text(entry.value), findsOneWidget);
        expect(tester.takeException(), isNull);
        await _dispose(tester);
      });
    }

    test('al abrir la app, el paywall de entrada toca cada 3 días', () {
      final now = DateTime(2026, 12, 23, 10);
      int ago(Duration d) => now.subtract(d).millisecondsSinceEpoch;
      expect(PaywallScreen.isGateDue(null, now), isTrue);
      expect(PaywallScreen.isGateDue(ago(const Duration(hours: 1)), now), isFalse);
      expect(PaywallScreen.isGateDue(ago(const Duration(days: 2, hours: 23)), now), isFalse);
      expect(PaywallScreen.isGateDue(ago(const Duration(days: 3)), now), isTrue);
    });

    testWidgets('por defecto no se muestra la línea benéfica', (tester) async {
      await _pumpPaywall(tester, size: size, plans: plans);
      expect(find.textContaining('donamos 1 \$'), findsNothing);
      await _dispose(tester);
    });

    for (final entry in {
      '320x568': const Size(320, 568),
      '375x667': const Size(375, 667),
      '393x852': size,
    }.entries) {
      testWidgets(
          'paywall_charity_enabled=true muestra la línea sobre los planes · ${entry.key}',
          (tester) async {
        RemoteConfigService.debugOverrides = {
          RemoteConfigService.paywallCharityEnabledKey: true,
        };
        await _pumpPaywall(tester, size: entry.value, plans: plans);
        final charity = find.textContaining('donamos 1 \$');
        expect(charity, findsOneWidget);
        // Encima de la etiqueta de prueba, que sobresale de la 1ª tarjeta.
        expect(
          tester.getBottomLeft(charity).dy,
          lessThan(tester.getTopLeft(find.text('3 DÍAS GRATIS')).dy),
        );
        expect(tester.takeException(), isNull);
        // Plan sin prueba: tampoco desborda.
        await tester.tap(find.text('Acceso Anual'));
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Comenzar ahora'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await _dispose(tester);
      });
    }

    testWidgets('por defecto el plan corto va arriba', (tester) async {
      await _pumpPaywall(tester, size: size, plans: plans);
      expect(top(tester, 'Acceso Mensual'), lessThan(top(tester, 'Acceso Anual')));
      expect(tester.takeException(), isNull);
      await _dispose(tester);
    });

    for (final value in ['long', 'annual', ' Long ']) {
      testWidgets('paywall_first_plan="$value" pone el plan largo arriba',
          (tester) async {
        RemoteConfigService.debugOverrides = {
          RemoteConfigService.paywallFirstPlanKey: value,
        };
        await _pumpPaywall(tester, size: size, plans: plans);
        expect(
            top(tester, 'Acceso Anual'), lessThan(top(tester, 'Acceso Mensual')));
        expect(tester.takeException(), isNull);
        await _dispose(tester);
      });
    }

    for (final value in ['short', 'monthly', 'valor-mal-escrito']) {
      testWidgets('paywall_first_plan="$value" deja el plan corto arriba',
          (tester) async {
        RemoteConfigService.debugOverrides = {
          RemoteConfigService.paywallFirstPlanKey: value,
        };
        await _pumpPaywall(tester, size: size, plans: plans);
        expect(
            top(tester, 'Acceso Mensual'), lessThan(top(tester, 'Acceso Anual')));
        await _dispose(tester);
      });
    }

    // Cabecera de beneficios + "Comenzar ahora" = seleccionado el anual (sin
    // prueba). Cabecera de la prueba + "Empezar gratis" = el mensual.
    void expectLongSelected() {
      expect(find.text('Chat ilimitado con IA'), findsOneWidget);
      expect(find.text('Comenzar ahora'), findsOneWidget);
    }

    void expectShortSelected() {
      expect(find.textContaining('así funciona tu'), findsOneWidget);
      expect(find.text('Empezar gratis'), findsOneWidget);
    }

    for (final value in ['long', 'annual', ' LONG ']) {
      testWidgets('paywall_default_plan="$value" preselecciona el largo',
          (tester) async {
        RemoteConfigService.debugOverrides = {
          RemoteConfigService.paywallDefaultPlanKey: value,
        };
        await _pumpPaywall(tester, size: size, plans: plans);
        expectLongSelected();
        await _dispose(tester);
      });
    }

    for (final value in ['short', 'monthly']) {
      testWidgets('paywall_default_plan="$value" preselecciona el corto',
          (tester) async {
        RemoteConfigService.debugOverrides = {
          RemoteConfigService.paywallDefaultPlanKey: value,
        };
        await _pumpPaywall(tester, size: size, plans: plans);
        expectShortSelected();
        await _dispose(tester);
      });
    }

    testWidgets('auto (o un valor desconocido) preselecciona el plan con prueba',
        (tester) async {
      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallDefaultPlanKey: 'cualquier-cosa',
      };
      await _pumpPaywall(tester, size: size, plans: plans);
      expectShortSelected();
      await _dispose(tester);
    });

    testWidgets('auto sin prueba disponible preselecciona el largo y no la anuncia',
        (tester) async {
      RevenueCatService.instance.seedTrialEligibility(false);
      await _pumpPaywall(tester, size: size, plans: plans);
      expectLongSelected();
      expect(find.textContaining('DÍAS GRATIS'), findsNothing);
      expect(tester.takeException(), isNull);
      await _dispose(tester);
    });

    testWidgets('"short" con un único plan cae al que existe', (tester) async {
      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallDefaultPlanKey: 'short',
      };
      await _pumpPaywall(tester,
          size: size, plans: (long: _annual, short: null));
      expectLongSelected();
      await _dispose(tester);
    });

    test('paywall_offering_in_app cambia la oferta solo fuera del onboarding',
        () {
      final current = Offering('default', '', const {}, [_monthlyWithTrial]);
      final noTrial = Offering('sin_prueba', '', const {}, [_annual]);
      final offerings = Offerings(
        {'default': current, 'sin_prueba': noTrial},
        current: current,
      );
      ({Package? long, Package? short}) read(ProviderListenable<
              ({Package? long, Package? short})>
          provider) {
        final container = ProviderContainer(
            overrides: [offeringsProvider.overrideWithValue(offerings)]);
        addTearDown(container.dispose);
        return container.read(provider);
      }

      // Sin configurar: los mismos planes en todos los paywalls.
      expect(read(paywallInAppPlansProvider), read(paywallPlansProvider));

      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOfferingInAppKey: 'sin_prueba',
      };
      expect(read(paywallPlansProvider).long, _monthlyWithTrial);
      expect(read(paywallInAppPlansProvider).long, _annual);

      // Mal escrita: no deja el paywall sin planes.
      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOfferingInAppKey: 'no_existe',
      };
      expect(read(paywallInAppPlansProvider), read(paywallPlansProvider));
    });

    for (final size in const [Size(320, 568), Size(393, 852)]) {
      testWidgets(
          'oferta única: precio rebajado, tachado y % reales · ${size.width.toInt()} px',
          (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final offer =
            _pkg('annual_offer', PackageType.annual, 22.49, '22,49 €', 'P1Y');
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              paywallPlansProvider
                  .overrideWithValue((long: _annual, short: _monthlyWithTrial)),
              oneTimeOfferPackageProvider.overrideWithValue(offer),
              subscriptionProvider
                  .overrideWith((ref) => _FakeSubscriptionNotifier()),
            ],
            child: MaterialApp(
              theme: ThemeData(fontFamily: 'Roboto'),
              home: const OneTimeOfferScreen(),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 400));
        // Referencia: el plan menos ventajoso del paywall (el mensual de
        // 17,99 € durante un año = 215,88 €), no el anual de 44,99 €.
        expect(find.text('Antes de irte,\n90 % de descuento'), findsOneWidget);
        expect(find.text('AHORRA 90 %'), findsOneWidget);
        expect(find.text('215,88 €'), findsOneWidget);
        expect(find.text('Frente a 1 año de Acceso Mensual'), findsOneWidget);
        expect(find.text('22,49 €/año'), findsOneWidget);
        expect(
            find.text('Se renueva a 22,49 €/año. Cancela cuando quieras.'),
            findsOneWidget);
        expect(find.text('Aprovechar la oferta'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await _dispose(tester);
      });
    }

    test('paywall_oto_offering: sin configurar o mal escrita no hay oferta', () {
      final current = Offering('default', '', const {}, [_annual]);
      final offer =
          _pkg('annual_offer', PackageType.annual, 22.49, '22,49 €', 'P1Y');
      final offerings = Offerings(
        {'default': current, 'oto': Offering('oto', '', const {}, [offer])},
        current: current,
      );
      Package? read() {
        final container = ProviderContainer(
            overrides: [offeringsProvider.overrideWithValue(offerings)]);
        addTearDown(container.dispose);
        return container.read(oneTimeOfferPackageProvider);
      }

      expect(read(), isNull);
      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOtoOfferingKey: 'no_existe',
      };
      expect(read(), isNull);
      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOtoOfferingKey: 'oto',
      };
      expect(read(), offer);
    });

    test('paywall_offering elige la oferta; si no existe, usa la actual', () {
      final current = Offering('default', '', const {}, [_annual]);
      final weekly = Offering('semanal_test', '', const {}, [_weeklyPaidIntro]);
      const empty = Offering('vacia', '', {}, []);
      final offerings = Offerings(
        {'default': current, 'semanal_test': weekly, 'vacia': empty},
        current: current,
      );
      final rc = RevenueCatService.instance;

      expect(rc.paywallOffering(offerings), current);

      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOfferingKey: 'semanal_test',
      };
      expect(rc.paywallOffering(offerings), weekly);

      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOfferingKey: ' semanal_test ',
      };
      expect(rc.paywallOffering(offerings), weekly);

      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOfferingKey: 'no_existe',
      };
      expect(rc.paywallOffering(offerings), current);

      RemoteConfigService.debugOverrides = {
        RemoteConfigService.paywallOfferingKey: 'vacia',
      };
      expect(rc.paywallOffering(offerings), current);
    });
  });
}
