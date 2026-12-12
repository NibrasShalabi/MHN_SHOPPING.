import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/health_program.dart';
import '../../domain/entities/program_submission.dart';

enum ProgramStep { form, payment, waiting, coach }

enum HealthProgramStatus { initial, loading, ready, submitting, failure }

class HealthProgramState extends Equatable {
  final HealthProgramStatus status;
  final HealthProgram? program;

  /// Answers keyed by field id — the shape is defined by the admin at
  /// runtime, so there's nothing fixed to type against.
  final Map<String, dynamic> answers;

  /// Validation messages keyed by field id, filled only after a submit
  /// attempt so the form doesn't scold the user while they're still typing.
  final Map<String, String> errors;

  final Failure? failure;

  /// Her latest request for this program (live), and whether it has loaded.
  final ProgramSubmission? submission;
  final bool submissionLoaded;

  /// She chose to fill the form again after a closed / finished request.
  final bool startingNew;
  final bool paying;
  final String? shamCashQr;

  /// What the page shows: the form, the payment step, waiting, or the coach.
  ProgramStep get step {
    final s = submission;
    if (s == null || startingNew || s.isClosed) return ProgramStep.form;
    return switch (s.payment) {
      ProgramPayment.unpaid || ProgramPayment.rejected => ProgramStep.payment,
      ProgramPayment.submitted => ProgramStep.waiting,
      ProgramPayment.verified || ProgramPayment.none => ProgramStep.coach,
    };
  }

  const HealthProgramState({
    this.status = HealthProgramStatus.initial,
    this.program,
    this.answers = const {},
    this.errors = const {},
    this.failure,
    this.submission,
    this.submissionLoaded = false,
    this.startingNew = false,
    this.paying = false,
    this.shamCashQr,
  });

  HealthProgramState copyWith({
    HealthProgramStatus? status,
    HealthProgram? program,
    Map<String, dynamic>? answers,
    Map<String, String>? errors,
    Failure? failure,
    ProgramSubmission? Function()? submission,
    bool? submissionLoaded,
    bool? startingNew,
    bool? paying,
    String? shamCashQr,
  }) {
    return HealthProgramState(
      status: status ?? this.status,
      program: program ?? this.program,
      answers: answers ?? this.answers,
      errors: errors ?? this.errors,
      failure: failure,
      submission: submission == null ? this.submission : submission(),
      submissionLoaded: submissionLoaded ?? this.submissionLoaded,
      startingNew: startingNew ?? this.startingNew,
      paying: paying ?? this.paying,
      shamCashQr: shamCashQr ?? this.shamCashQr,
    );
  }

  @override
  List<Object?> get props => [status, program, answers, errors, failure, submission, submissionLoaded, startingNew, paying, shamCashQr];
}