import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_constants.dart';
import 'product_variants.dart';

enum PricingKind { money, points }

class Product extends Equatable {
  final String id;
  final String categoryId;
  final String? filterId;
  final String name;
  final List<String> imageUrls;
  final double price;
  final PricingKind pricing;
  final bool isOrderable;
  /// Pieces left; null = not counted (sold without a limit).
  final int? stock;
  final String? description;
  final String? ingredients;
  final String? benefits;
  final String? usage;

  /// Safety notes (pregnancy, children…) — shown with the app's disclaimer.
  final String? warnings;
  final bool isNew;
  /// Whatever the admin's size set holds — S/M/L, 1-4 years, 38/39/40…
  final List<String> sizes;
  final List<ProductColor> colors;
  final List<SizeGuideRow> sizeGuide;

  /// A size's own price when it differs (6 pieces vs 12); [price] is the
  /// cheapest, which cards show.
  final Map<String, double> sizePrices;

  // NEW: خصم دائم على المنتج
  final double? discountPercentage;
  final DateTime? discountEndTime;

  /// Supply shipping per piece (source → shop), added at checkout. 0 = free.
  final double shippingPrice;

  /// Set when a supplier sells it — ordered from them on WhatsApp, not the cart.
  final String? supplierId;

  /// Copied from its category by the admin: hidden from male accounts.
  final bool femaleOnly;

  const Product({
    required this.id,
    required this.categoryId,
    this.filterId,
    required this.name,
    this.imageUrls = const [],
    required this.price,
    this.pricing = PricingKind.money,
    this.isOrderable = true,
    this.stock,
    this.description,
    this.ingredients,
    this.benefits,
    this.usage,
    this.warnings,
    this.isNew = false,
    this.sizes = const [],
    this.colors = const [],
    this.sizeGuide = const [],
    this.sizePrices = const {},
    this.discountPercentage,
    this.discountEndTime,
    this.shippingPrice = 0,
    this.supplierId,
    this.femaleOnly = false,
  });

  bool get isInStock => stock == null || stock! > 0;

  /// Few left — the only time customers see a count ("باقي 7 فقط"), like
  /// Temu and Shein. A product with plenty, or not counted, shows none.
  bool get isLowStock => stock != null && stock! > 0 && stock! <= AppConstants.lowStockThreshold;
  bool get hasSizes => sizes.isNotEmpty;
  bool get hasColors => colors.isNotEmpty;
  bool get hasSizeGuide => sizeGuide.isNotEmpty;
  String? get thumbnailUrl => imageUrls.isEmpty ? null : imageUrls.first;

  bool get hasActiveDiscount {
    if (discountPercentage == null || discountPercentage == 0) return false;
    if (discountEndTime != null && DateTime.now().isAfter(discountEndTime!)) return false;
    return true;
  }

  double get effectivePrice {
    if (!hasActiveDiscount) return price;
    return price * (1 - (discountPercentage! / 100));
  }

  double get savingsAmount => price - effectivePrice;

  /// The same product with a time-limited discount (a fire deal).
  Product withDiscount(double percentage, DateTime endTime) =>
      _copy(discountPercentage: percentage, discountEndTime: endTime);

  /// Priced as [size] — the details page and the cart use the picked one.
  Product forSize(String? size) => switch (sizePrices[size]) {
        final p? when p != price => _copy(price: p),
        _ => this,
      };

  Product _copy({double? price, double? discountPercentage, DateTime? discountEndTime}) => Product(
        id: id,
        categoryId: categoryId,
        filterId: filterId,
        name: name,
        imageUrls: imageUrls,
        price: price ?? this.price,
        pricing: pricing,
        isOrderable: isOrderable,
        stock: stock,
        description: description,
        ingredients: ingredients,
        benefits: benefits,
        usage: usage,
        warnings: warnings,
        isNew: isNew,
        sizes: sizes,
        colors: colors,
        sizeGuide: sizeGuide,
        sizePrices: sizePrices,
        discountPercentage: discountPercentage ?? this.discountPercentage,
        discountEndTime: discountEndTime ?? this.discountEndTime,
        shippingPrice: shippingPrice,
        supplierId: supplierId,
        femaleOnly: femaleOnly,
      );

  @override
  List<Object?> get props => [
    id, categoryId, filterId, name, imageUrls, price, pricing,
    isOrderable, stock, description, ingredients, benefits, usage, warnings,
    isNew, sizes, colors, sizeGuide, sizePrices,
    discountPercentage, discountEndTime, shippingPrice, supplierId, femaleOnly,
  ];
}