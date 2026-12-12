import 'package:equatable/equatable.dart';

/// Where this order goes — asked right before it's placed, filled from the
/// profile. It's saved on the order only (the profile has its own edit rules).
class DeliveryDetails extends Equatable {
  final String governorate;
  final String address;
  final String phone;

  const DeliveryDetails({this.governorate = '', this.address = '', this.phone = ''});

  bool get isComplete => governorate.isNotEmpty && address.trim().length >= 3 && phone.trim().length >= 9;

  @override
  List<Object?> get props => [governorate, address, phone];
}
