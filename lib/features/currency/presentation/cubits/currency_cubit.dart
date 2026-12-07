import '../../../../core/bloc/safe_cubit.dart';
import '../../data/exchange_rates_repository.dart';
import '../../domain/currency.dart';
import 'currency_state.dart';

class CurrencyCubit extends SafeCubit<CurrencyState> {
  final ExchangeRatesRepository _repository;

  CurrencyCubit(this._repository, {double? initialUsd})
      : super(CurrencyState(
          amount: initialUsd,
          ownRates: {
            for (final c in Currency.values)
              if (_repository.ownRate(c) case final r?) c: r,
          },
        ));

  Future<void> load() async {
    final shop = await _repository.shopRates();
    emit(state.copyWith(shopRates: shop.rates, updatedAt: shop.updatedAt));
  }

  void setAmount(double? amount) => emit(state.copyWith(amount: () => amount));

  void setCurrency(Currency c) => emit(state.copyWith(currency: c));

  /// Flips the direction and carries the result over as the new amount.
  void swap() => emit(state.copyWith(fromUsd: !state.fromUsd, amount: () => state.result));

  Future<void> setOwnRate(double? rate) async {
    await _repository.setOwnRate(state.currency, rate);
    final own = {...state.ownRates}..remove(state.currency);
    emit(state.copyWith(ownRates: {...own, if (rate != null) state.currency: rate}));
  }
}
