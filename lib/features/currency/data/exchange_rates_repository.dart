import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/services/shared_prefs_service.dart';
import '../domain/currency.dart';

/// The shop's rates (config/rates, set from the dashboard) and the ones a
/// customer typed for themselves, which win on their device.
class ExchangeRatesRepository {
  final FirebaseFirestore _db;

  ExchangeRatesRepository(this._db);

  /// Read once per app run — rates move daily, not by the minute.
  Future<({Map<Currency, double> rates, DateTime? updatedAt})>? _shop;

  Future<({Map<Currency, double> rates, DateTime? updatedAt})> shopRates() => _shop ??= _load();

  Future<({Map<Currency, double> rates, DateTime? updatedAt})> _load() async {
    try {
      final d = (await _db.collection('config').doc('rates').get()).data() ?? const {};
      return (
        rates: {for (final c in Currency.values) if (d[c.code] case final num v when v > 0) c: v.toDouble()},
        updatedAt: (d['updatedAt'] as Timestamp?)?.toDate(),
      );
    } catch (_) {
      _shop = null; // offline: try again next time, the customer's own rate still works
      return (rates: const <Currency, double>{}, updatedAt: null);
    }
  }

  double? ownRate(Currency c) => SharedPrefsService.ownRate(c.code);

  /// Null goes back to the shop's rate.
  Future<void> setOwnRate(Currency c, double? rate) => SharedPrefsService.setOwnRate(c.code, rate);
}
