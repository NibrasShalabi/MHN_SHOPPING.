import 'package:equatable/equatable.dart';

/// Where a program's payment stands. The coach's WhatsApp opens only once
/// the admin has [verified] it; [none] = a free program (or an older request).
enum ProgramPayment {
  none,
  unpaid,
  submitted,
  verified,
  rejected;

  static ProgramPayment fromKey(String? key) => values.firstWhere((p) => p.name == key, orElse: () => none);
}

/// The customer's latest request for one program — what the page shows next.
class ProgramSubmission extends Equatable {
  final String path;

  /// 'new', 'contacted' or 'closed' — set by the admin.
  final String status;
  final ProgramPayment payment;
  final double? amount;
  final String? rejectReason;

  const ProgramSubmission({
    required this.path,
    required this.status,
    required this.payment,
    this.amount,
    this.rejectReason,
  });

  /// Closed by the admin: the customer may start a new one.
  bool get isClosed => status == 'closed';

  bool get canContactCoach => payment == ProgramPayment.none || payment == ProgramPayment.verified;

  @override
  List<Object?> get props => [path, status, payment, amount, rejectReason];
}
