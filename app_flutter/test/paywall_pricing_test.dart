import 'package:biblia_chat/features/subscription/presentation/utils/paywall_pricing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

Package _pkg(
  String id,
  double price,
  String? period, {
  PackageType type = PackageType.custom,
}) {
  return Package(
    id,
    type,
    StoreProduct(id, '', id, price, '\$$price', 'USD',
        subscriptionPeriod: period),
    const PresentedOfferingContext('test', null, null),
  );
}

Offering _offering(List<Package> packages) =>
    Offering('test', '', const {}, packages);

void main() {
  group('BillingPeriod', () {
    test('lee el periodo ISO del producto', () {
      expect(BillingPeriod.parseIso('P1W')!.accessTitle, 'Acceso Semanal');
      expect(BillingPeriod.parseIso('P7D')!.accessTitle, 'Acceso Semanal');
      expect(BillingPeriod.parseIso('P1M')!.accessTitle, 'Acceso Mensual');
      expect(BillingPeriod.parseIso('P3M')!.accessTitle, 'Acceso Trimestral');
      expect(BillingPeriod.parseIso('P1Y')!.accessTitle, 'Acceso Anual');
      expect(BillingPeriod.parseIso('P12M')!.accessTitle, 'Acceso Anual');
      expect(BillingPeriod.parseIso('basura'), isNull);
    });

    test('textos de un plan semanal', () {
      final week = BillingPeriod.of(_pkg('w', 4.99, 'P1W'))!;
      expect(week.perPhrase, 'a la semana');
      expect(week.unitSuffix, '/sem');
      expect(week.analyticsLabel, 'weekly');
    });

    test('sin periodo ISO cae al tipo de paquete; lifetime no tiene periodo',
        () {
      expect(
        BillingPeriod.of(_pkg('m', 14.99, null, type: PackageType.monthly))!
            .analyticsLabel,
        'monthly',
      );
      expect(
        BillingPeriod.of(_pkg('l', 99, null, type: PackageType.lifetime)),
        isNull,
      );
    });
  });

  group('PaywallPricing', () {
    final weekly = _pkg('weekly', 4.99, 'P1W');
    final monthly = _pkg('monthly', 14.99, 'P1M');
    final annual = _pkg('annual', 39.99, 'P1Y');

    test('coloca los planes como largo y corto sea cual sea el orden', () {
      final plans = PaywallPricing.selectPlans(_offering([weekly, annual]));
      expect(plans.long, annual);
      expect(plans.short, weekly);
    });

    test('una oferta con un solo plan no tiene plan corto', () {
      final plans = PaywallPricing.selectPlans(_offering([weekly]));
      expect(plans.long, weekly);
      expect(plans.short, isNull);
    });

    test('anual frente a mensual conserva los números de siempre', () {
      expect(
          PaywallPricing.equivalentPrice(annual, BillingPeriod.month), '\$3.33');
      expect(PaywallPricing.savingsPercent(monthly, annual), 78);
    });

    test('anual frente a semanal se expresa por semana', () {
      final week = BillingPeriod.of(weekly);
      expect(PaywallPricing.equivalentPrice(annual, week), '\$0.77');
      expect(PaywallPricing.savingsPercent(weekly, annual), 85);
    });

    test('no hay equivalente ni ahorro contra un periodo igual o mayor', () {
      expect(PaywallPricing.equivalentPrice(monthly, BillingPeriod.month),
          isNull);
      expect(PaywallPricing.savingsPercent(annual, monthly), isNull);
    });
  });
}
