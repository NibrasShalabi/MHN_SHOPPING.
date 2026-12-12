import 'package:equatable/equatable.dart';

/// What the customer pays in the app: items + supply shipping (per piece).
/// Delivery to their governorate goes with Al-Qadmous and is paid to them
/// on receipt, so it's not part of the order.
///
/// Built from the cart for display, and again inside the checkout
/// transaction from the product docs — the stored order uses the latter.
class OrderBreakdown extends Equatable {
  final double itemsTotal;
  final double supplyShipping;

  const OrderBreakdown({required this.itemsTotal, required this.supplyShipping});

  factory OrderBreakdown.compute(Iterable<({double unitPrice, double shippingPerUnit, int quantity})> lines) {
    var items = 0.0;
    var supply = 0.0;
    for (final l in lines) {
      items += l.unitPrice * l.quantity;
      supply += l.shippingPerUnit * l.quantity;
    }
    return OrderBreakdown(itemsTotal: items, supplyShipping: supply);
  }

  double get total => itemsTotal + supplyShipping;

  @override
  List<Object?> get props => [itemsTotal, supplyShipping];
}
