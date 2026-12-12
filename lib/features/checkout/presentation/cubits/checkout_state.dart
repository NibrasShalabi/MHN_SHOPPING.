import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/delivery_details.dart';
import '../../../../core/config/features.dart';

enum CheckoutStatus { initial, loadingAddresses, ready, submitting, success, failure }

class CheckoutState extends Equatable {
  final CheckoutStatus status;
  final Map<String, String> paymentAddresses;

  /// Bucket path of the Sham Cash receive QR, shown above its number.
  final String? shamCashQr;
  /// The delivery form's starting values (from the profile).
  final DeliveryDetails delivery;
  final String selectedMethod;
  final bool hasReceipt;
  final String? orderId;
  final Failure? failure;

  const CheckoutState({
    this.status = CheckoutStatus.initial,
    this.paymentAddresses = const {},
    this.shamCashQr,
    this.delivery = const DeliveryDetails(),
    this.selectedMethod = 'trc20',
    this.hasReceipt = false,
    this.orderId,
    this.failure,
  });

  String get selectedAddress => paymentAddresses[selectedMethod] ?? '';
  bool get hasPaymentMethods => paymentAddresses.isNotEmpty;
  bool get isShamCash => selectedMethod == 'sham_cash';
  /// Sham Cash proves payment with a receipt photo only while uploads are on;
  /// otherwise every method uses a transaction number (checked on the page).
  bool get needsReceipt => isShamCash && Features.receiptUploads;

  bool get canSubmit =>
      selectedAddress.isNotEmpty && status == CheckoutStatus.ready && (needsReceipt ? hasReceipt : true);

  CheckoutState copyWith({
    CheckoutStatus? status,
    Map<String, String>? paymentAddresses,
    String? shamCashQr,
    DeliveryDetails? delivery,
    String? selectedMethod,
    bool? hasReceipt,
    bool clearReceipt = false,
    String? orderId,
    Failure? failure,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      paymentAddresses: paymentAddresses ?? this.paymentAddresses,
      shamCashQr: shamCashQr ?? this.shamCashQr,
      delivery: delivery ?? this.delivery,
      selectedMethod: selectedMethod ?? this.selectedMethod,
      hasReceipt: clearReceipt ? false : (hasReceipt ?? this.hasReceipt),
      orderId: orderId ?? this.orderId,
      failure: failure,
    );
  }

  @override
  List<Object?> get props => [
    status, paymentAddresses, shamCashQr, delivery, selectedMethod, hasReceipt, orderId, failure,
  ];
}