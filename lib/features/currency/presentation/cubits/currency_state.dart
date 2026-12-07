import 'package:equatable/equatable.dart';

import '../../domain/currency.dart';

class CurrencyState extends Equatable {
  final Currency currency;
  final double? amount;

  /// Dollars → [currency]; false converts back to dollars.
  final bool fromUsd;
  final Map<Currency, double> shopRates;
  final Map<Currency, double> ownRates;
  final DateTime? updatedAt;

  const CurrencyState({
    this.currency = Currency.syp,
    this.amount,
    this.fromUsd = true,
    this.shopRates = const {},
    this.ownRates = const {},
    this.updatedAt,
  });

  bool get isOwnRate => ownRates.containsKey(currency);
  double? get rate => ownRates[currency] ?? shopRates[currency];

  double? get result => switch ((amount, rate)) {
        (final a?, final r?) => fromUsd ? a * r : a / r,
        _ => null,
      };

  /// Decimals of what's typed and what comes out, by direction.
  int get inputDecimals => fromUsd ? 2 : currency.decimals;
  int get resultDecimals => fromUsd ? currency.decimals : 2;

  CurrencyState copyWith({
    Currency? currency,
    double? Function()? amount,
    bool? fromUsd,
    Map<Currency, double>? shopRates,
    Map<Currency, double>? ownRates,
    DateTime? updatedAt,
  }) =>
      CurrencyState(
        currency: currency ?? this.currency,
        amount: amount == null ? this.amount : amount(),
        fromUsd: fromUsd ?? this.fromUsd,
        shopRates: shopRates ?? this.shopRates,
        ownRates: ownRates ?? this.ownRates,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  @override
  List<Object?> get props => [currency, amount, fromUsd, shopRates, ownRates, updatedAt];
}
