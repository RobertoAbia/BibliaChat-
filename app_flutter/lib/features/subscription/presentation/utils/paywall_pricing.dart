import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../../../core/services/revenue_cat_service.dart';

enum BillingUnit { day, week, month, year }

/// Periodo de facturación de una suscripción, leído del producto real
/// (P1W, P1M, P1Y...). De aquí salen todos los textos de periodo del paywall,
/// de modo que un plan nuevo (p.ej. semanal) se pinta bien sin tocar código.
class BillingPeriod {
  final int count;
  final BillingUnit unit;

  const BillingPeriod(this.count, this.unit);

  static const BillingPeriod month = BillingPeriod(1, BillingUnit.month);

  /// Periodo del paquete, o null si no es una suscripción periódica
  /// (lifetime, consumible...).
  static BillingPeriod? of(Package? package) {
    if (package == null) return null;
    final iso = package.storeProduct.subscriptionPeriod;
    final parsed = iso == null ? null : parseIso(iso);
    if (parsed != null) return parsed;
    switch (package.packageType) {
      case PackageType.weekly:
        return const BillingPeriod(1, BillingUnit.week);
      case PackageType.monthly:
        return month;
      case PackageType.twoMonth:
        return const BillingPeriod(2, BillingUnit.month);
      case PackageType.threeMonth:
        return const BillingPeriod(3, BillingUnit.month);
      case PackageType.sixMonth:
        return const BillingPeriod(6, BillingUnit.month);
      case PackageType.annual:
        return const BillingPeriod(1, BillingUnit.year);
      default:
        return null;
    }
  }

  /// Parsea una duración ISO 8601 simple (`P1W`, `P7D`, `P3M`, `P1Y`).
  static BillingPeriod? parseIso(String iso) {
    final m = RegExp(r'^P(\d+)([DWMY])$').firstMatch(iso.trim().toUpperCase());
    if (m == null) return null;
    final n = int.parse(m.group(1)!);
    if (n <= 0) return null;
    switch (m.group(2)) {
      case 'D':
        // Las tiendas a veces expresan la semana como P7D.
        return n % 7 == 0
            ? BillingPeriod(n ~/ 7, BillingUnit.week)
            : BillingPeriod(n, BillingUnit.day);
      case 'W':
        return BillingPeriod(n, BillingUnit.week);
      case 'M':
        return n % 12 == 0
            ? BillingPeriod(n ~/ 12, BillingUnit.year)
            : BillingPeriod(n, BillingUnit.month);
      default:
        return BillingPeriod(n, BillingUnit.year);
    }
  }

  /// Duración aproximada en días (para comparar y prorratear precios).
  double get days {
    switch (unit) {
      case BillingUnit.day:
        return count.toDouble();
      case BillingUnit.week:
        return count * 7.0;
      case BillingUnit.month:
        return count * 365.25 / 12;
      case BillingUnit.year:
        return count * 365.25;
    }
  }

  bool get isYearly => unit == BillingUnit.year && count == 1;

  /// Título de la tarjeta: "Acceso Semanal", "Acceso Anual"...
  String get accessTitle {
    if (count == 1) {
      switch (unit) {
        case BillingUnit.day:
          return 'Acceso Diario';
        case BillingUnit.week:
          return 'Acceso Semanal';
        case BillingUnit.month:
          return 'Acceso Mensual';
        case BillingUnit.year:
          return 'Acceso Anual';
      }
    }
    if (unit == BillingUnit.month) {
      if (count == 2) return 'Acceso Bimestral';
      if (count == 3) return 'Acceso Trimestral';
      if (count == 6) return 'Acceso Semestral';
    }
    return 'Acceso Premium';
  }

  /// Frase de cobro: "a la semana", "al mes", "cada 3 meses"...
  String get perPhrase {
    if (count == 1) {
      switch (unit) {
        case BillingUnit.day:
          return 'al día';
        case BillingUnit.week:
          return 'a la semana';
        case BillingUnit.month:
          return 'al mes';
        case BillingUnit.year:
          return 'al año';
      }
    }
    return 'cada $count $_pluralNoun';
  }

  /// Duración: "1 semana", "3 meses"...
  String get durationPhrase {
    if (count != 1) return '$count $_pluralNoun';
    switch (unit) {
      case BillingUnit.day:
        return '1 día';
      case BillingUnit.week:
        return '1 semana';
      case BillingUnit.month:
        return '1 mes';
      case BillingUnit.year:
        return '1 año';
    }
  }

  /// Primer tramo: "la primera semana", "los primeros 3 meses"...
  String get firstPhrase {
    final feminine = unit == BillingUnit.week;
    if (count != 1) {
      return '${feminine ? 'las primeras' : 'los primeros'} $count $_pluralNoun';
    }
    switch (unit) {
      case BillingUnit.day:
        return 'el primer día';
      case BillingUnit.week:
        return 'la primera semana';
      case BillingUnit.month:
        return 'el primer mes';
      case BillingUnit.year:
        return 'el primer año';
    }
  }

  /// Sufijo de precio: "/sem", "/mes", "/año", "/3 meses"...
  String get unitSuffix {
    if (count == 1) {
      switch (unit) {
        case BillingUnit.day:
          return '/día';
        case BillingUnit.week:
          return '/sem';
        case BillingUnit.month:
          return '/mes';
        case BillingUnit.year:
          return '/año';
      }
    }
    return '/$count $_pluralNoun';
  }

  /// Etiqueta estable para analytics (`plan_type`).
  String get analyticsLabel {
    if (count == 1) {
      switch (unit) {
        case BillingUnit.day:
          return 'daily';
        case BillingUnit.week:
          return 'weekly';
        case BillingUnit.month:
          return 'monthly';
        case BillingUnit.year:
          return 'annual';
      }
    }
    return '${count}_${unit.name}';
  }

  String get _pluralNoun {
    switch (unit) {
      case BillingUnit.day:
        return 'días';
      case BillingUnit.week:
        return 'semanas';
      case BillingUnit.month:
        return 'meses';
      case BillingUnit.year:
        return 'años';
    }
  }
}

/// Helpers de precios y copys del paywall derivados de los datos reales del
/// producto (RevenueCat / App Store). Así cualquier offering de RevenueCat se
/// pinta correctamente sin tocar código.
class PaywallPricing {
  PaywallPricing._();

  /// Los dos planes que muestra el paywall, sacados de la oferta tal cual
  /// esté montada en RevenueCat: se toman sus dos primeros paquetes de
  /// suscripción (en el orden de RevenueCat) y se colocan como plan largo y
  /// plan corto según su periodo. Con un solo paquete, solo hay plan largo.
  static ({Package? long, Package? short}) selectPlans(Offering? offering) {
    final plans = (offering?.availablePackages ?? const <Package>[])
        .where((p) => BillingPeriod.of(p) != null)
        .take(2)
        .toList()
      ..sort((a, b) =>
          BillingPeriod.of(b)!.days.compareTo(BillingPeriod.of(a)!.days));
    return (
      long: plans.isNotEmpty ? plans[0] : null,
      short: plans.length > 1 ? plans[1] : null,
    );
  }

  /// Días de prueba gratuita del paquete, o null si el producto no tiene
  /// trial gratuito (intro price con precio 0).
  static int? freeTrialDays(Package? package) =>
      RevenueCatService.freeTrialDaysOf(package);

  /// Texto de una oferta introductoria DE PAGO (precio rebajado al empezar),
  /// o null si el paquete no tiene o si su oferta es un trial gratuito.
  /// Ej.: "$0.99 la primera semana", "$1.99 al mes durante 3 meses".
  static String? paidIntroText(Package? package) {
    final intro = package?.storeProduct.introductoryPrice;
    if (intro == null || intro.price <= 0) return null;
    final BillingUnit unit;
    switch (intro.periodUnit) {
      case PeriodUnit.day:
        unit = BillingUnit.day;
      case PeriodUnit.week:
        unit = BillingUnit.week;
      case PeriodUnit.month:
        unit = BillingUnit.month;
      case PeriodUnit.year:
        unit = BillingUnit.year;
      case PeriodUnit.unknown:
        return null;
    }
    final each = BillingPeriod(intro.periodNumberOfUnits, unit);
    if (intro.cycles <= 1) {
      // Pago único por todo el periodo introductorio.
      return '${intro.priceString} ${each.firstPhrase}';
    }
    // Pago recurrente rebajado durante varios periodos.
    final total = BillingPeriod(each.count * intro.cycles, unit);
    return '${intro.priceString} ${each.perPhrase} durante ${total.durationPhrase}';
  }

  static bool hasFreeTrial(Package? package) => freeTrialDays(package) != null;

  /// Formatea [amount] copiando el formato del precio que da la tienda para
  /// ese producto (símbolo, su posición y separador decimal), de modo que un
  /// importe calculado por la app se lea igual que los que vienen de la
  /// tienda: "44,99 €" → "3,75 €"; "$39.99" → "$3.33".
  static String formatLike(double amount, StoreProduct product) {
    final template = product.priceString;
    final match = RegExp(r'\d[\d.,]*').firstMatch(template);
    if (match == null) return formatPrice(amount, product.currencyCode);
    final number = match.group(0)!;
    final decimal = RegExp(r'[.,](?=\d{1,2}$)').firstMatch(number)?.group(0);
    final formatted = decimal == null
        ? amount.round().toString()
        : amount.toStringAsFixed(2).replaceFirst('.', decimal);
    return template.replaceRange(match.start, match.end, formatted);
  }

  /// Precio formateado con la moneda del producto (ej. "$3.33").
  static String formatPrice(double amount, String currencyCode) {
    try {
      return NumberFormat.simpleCurrency(name: currencyCode).format(amount);
    } catch (_) {
      return amount.toStringAsFixed(2);
    }
  }

  /// Precio del plan largo prorrateado a un periodo más corto (p.ej. el
  /// anual expresado por semana o por mes), formateado. Null si no se puede
  /// calcular o si [per] no es más corto que el periodo del plan.
  static String? equivalentPrice(Package? long, BillingPeriod? per) {
    final product = long?.storeProduct;
    final period = BillingPeriod.of(long);
    if (product == null || period == null || per == null) return null;
    if (product.price <= 0 || per.days >= period.days * 0.99) return null;
    return formatLike(product.price * per.days / period.days, product);
  }

  /// Porcentaje de ahorro del plan largo frente a pagar el corto durante el
  /// mismo tiempo. Null si no se puede calcular o si no hay ahorro real.
  static int? savingsPercent(Package? short, Package? long) {
    final s = short?.storeProduct.price;
    final l = long?.storeProduct.price;
    final sp = BillingPeriod.of(short);
    final lp = BillingPeriod.of(long);
    if (s == null || l == null || sp == null || lp == null) return null;
    if (s <= 0 || l <= 0 || lp.days <= sp.days) return null;
    final pct = ((1 - l / (s * lp.days / sp.days)) * 100).round();
    return pct > 0 ? pct : null;
  }

  /// Objetivo legible según el motivo elegido en el onboarding.
  static String objectivePhrase(String? motive) {
    switch (motive) {
      case 'difficult_moment':
        return 'atravesar este momento difícil con fe';
      case 'spiritual_growth':
        return 'crecer en tu fe';
      case 'feeling_distant':
        return 'reconectar con Dios';
      case 'understand_bible':
        return 'entender mejor la Palabra';
      default:
        return 'fortalecer tu fe';
    }
  }
}
