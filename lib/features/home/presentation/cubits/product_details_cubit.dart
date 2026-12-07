import 'dart:async';
import '../../../../core/bloc/safe_cubit.dart';

import '../../../../core/error/failures.dart';
import '../../data/repository/catalog_repository.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_variants.dart';
import '../../../deals/data/repositories/promotion_repository.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends SafeCubit<ProductDetailsState> {
  final CatalogRepository _catalogRepository;
  final PromotionRepository _promotionRepository;
  final String productId;

  Timer? _refreshTimer;

  /// The live fire-deal discount, kept so picking a size reprices at once.
  double _dealPct = 0;

  ProductDetailsCubit(
      this._catalogRepository,
      this._promotionRepository, {
        required this.productId,
      }) : super(const ProductDetailsState());

  void startPromotionRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(minutes: 1), (_) => load());
  }

  @override
  Future<void> close() {
    _refreshTimer?.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(state.copyWith(status: ProductDetailsStatus.loading, failure: null));
    try {
      final product = await _catalogRepository.getProduct(productId);

      _dealPct = await _promotionRepository.getActiveDiscountPercentage(productId);
      final appliedPrice = _priceOf(product, state.size);

      final prevPrice = state.appliedPrice;
      emit(state.copyWith(
        status: ProductDetailsStatus.success,
        product: product,
        appliedPrice: appliedPrice,
        priceChanged: prevPrice != null && prevPrice != appliedPrice,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: ProductDetailsStatus.failure,
        failure: mapExceptionToFailure(e),
      ));
    }
  }

  void increaseQuantity() {
    if (!state.canIncrease) return;
    emit(state.copyWith(quantity: state.quantity + 1));
  }

  void decreaseQuantity() {
    if (!state.canDecrease) return;
    emit(state.copyWith(quantity: state.quantity - 1));
  }

  void selectSize(String size) =>
      emit(state.copyWith(size: size, appliedPrice: state.product == null ? null : _priceOf(state.product!, size)));

  double _priceOf(Product product, String? size) {
    final sized = product.forSize(size);
    return _dealPct > 0 ? sized.price * (1 - _dealPct / 100) : sized.effectivePrice;
  }

  void selectColor(ProductColor color) => emit(state.copyWith(color: color));
}