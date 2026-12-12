import 'package:file_picker/file_picker.dart';
import '../../../../core/bloc/safe_cubit.dart';

import '../../../../core/error/failures.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../../data/repositories/firebase_checkout_service.dart';
import '../../domain/entities/delivery_details.dart';
import 'checkout_state.dart';

class CheckoutCubit extends SafeCubit<CheckoutState> {
  final CheckoutService _service;
  PlatformFile? _receiptPlatformFile;

  CheckoutCubit(this._service) : super(const CheckoutState());

  void setReceiptFile(PlatformFile file) {
    _receiptPlatformFile = file;
    emit(state.copyWith(hasReceipt: true));
  }
  Future<void> loadAddresses() async {
    if (isClosed) return;
    emit(state.copyWith(status: CheckoutStatus.loadingAddresses));
    try {
      // Future.wait rethrows the first ServerException as-is.
      final results = await Future.wait<Object?>([
        _service.getPaymentAddresses(),
        _service.getDeliveryDefaults(),
      ]);
      final payment = results[0] as ({Map<String, String> addresses, String? shamCashQr});
      final addresses = payment.addresses;
      final delivery = results[1] as DeliveryDetails;
      if (isClosed) return;
      emit(state.copyWith(
        status: CheckoutStatus.ready,
        paymentAddresses: addresses,
        shamCashQr: payment.shamCashQr,
        // The default may have been switched off by the admin.
        selectedMethod: addresses.containsKey(state.selectedMethod) || addresses.isEmpty
            ? state.selectedMethod
            : addresses.keys.first,
        delivery: delivery,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(
        status: CheckoutStatus.failure,
        failure: mapExceptionToFailure(e),
      ));
    }
  }

  void selectMethod(String method) {
    emit(state.copyWith(
      selectedMethod: method,
      clearReceipt: true,
    ));
  }
  Future<void> submit({required List<CartItem> items, required DeliveryDetails delivery, String? txid}) async {
    if (isClosed) return;
    emit(state.copyWith(status: CheckoutStatus.submitting));
    try {
      String? receiptUrl;
      final pointsOnly = items.every((i) => i.isPoints);

      if (!pointsOnly && state.needsReceipt && _receiptPlatformFile != null) {
        receiptUrl = await _service.uploadReceipt(
          orderId: 'tmp_${DateTime.now().millisecondsSinceEpoch}',
          file: _receiptPlatformFile!,
        );
      }

      final orderId = await _service.placeOrder(
        items: items,
        paymentMethod: pointsOnly ? 'points' : state.selectedMethod,
        delivery: delivery,
        txid: txid,
        receiptUrl: receiptUrl,
      );

      if (isClosed) return;
      emit(state.copyWith(status: CheckoutStatus.success, orderId: orderId));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(
        status: CheckoutStatus.failure,
        failure: mapExceptionToFailure(e),
      ));
    }
  }
}