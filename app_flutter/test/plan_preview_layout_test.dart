import 'package:biblia_chat/features/onboarding/presentation/widgets/onboarding_plan_preview_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Renderiza el plan preview en un iPhone SE (320x568 pt) con la letra del
/// sistema ampliada: cualquier desbordamiento de layout hace fallar el test.
Future<void> _pump(WidgetTester tester, {required bool isLoading}) async {
  tester.view.physicalSize = const Size(320, 568);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: const MediaQueryData(
          size: Size(320, 568),
          textScaler: TextScaler.linear(1.3),
        ),
        child: Scaffold(
          body: OnboardingPlanPreviewPage(
            motive: 'difficult_moment',
            motiveDetail: 'family_issues',
            isLoading: isLoading,
            onStart: () {},
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('cabe en una pantalla pequeña con letra grande', (tester) async {
    await _pump(tester, isLoading: false);
    expect(find.text('Comenzar'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mientras guarda muestra carga y no admite más pulsaciones',
      (tester) async {
    await _pump(tester, isLoading: true);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Comenzar'), findsNothing);
    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
    expect(tester.takeException(), isNull);
  });
}
