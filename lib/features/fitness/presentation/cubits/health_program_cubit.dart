import 'dart:async';

import '../../../../core/bloc/safe_cubit.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failures.dart';
import '../../data/repository/fitness_repository.dart';
import '../../domain/entities/dynamic_form_field.dart';
import '../../domain/entities/program_submission.dart';
import 'health_program_state.dart';

class HealthProgramCubit extends SafeCubit<HealthProgramState> {
  final FitnessRepository _repository;
  final String programId;

  StreamSubscription<ProgramSubmission?>? _latest;

  HealthProgramCubit(this._repository, {required this.programId})
      : super(const HealthProgramState());

  Future<void> load() async {
    emit(state.copyWith(status: HealthProgramStatus.loading, failure: null));
    try {
      final program = await _repository.getProgram(programId);
      emit(state.copyWith(status: HealthProgramStatus.ready, program: program));
      await _latest?.cancel();
      _latest = _repository.watchLatest(programId).listen(
            (s) => emit(state.copyWith(submission: () => s, submissionLoaded: true)),
            onError: (_) => emit(state.copyWith(submissionLoaded: true)),
          );
      if ((program.priceUsd ?? 0) > 0) {
        _repository.getShamCashQr().then<void>((qr) => emit(state.copyWith(shamCashQr: qr)), onError: (_) {});
      }
    } catch (e) {
      emit(state.copyWith(
        status: HealthProgramStatus.failure,
        failure: mapExceptionToFailure(e),
      ));
    }
  }

  void updateAnswer(String fieldId, dynamic value) {
    final answers = Map<String, dynamic>.from(state.answers)..[fieldId] = value;

    // Clear this field's error as soon as it's touched — leaving stale red
    // text under a field the user just fixed reads as broken.
    final errors = Map<String, String>.from(state.errors)..remove(fieldId);

    emit(state.copyWith(answers: answers, errors: errors));
  }

  Future<void> submit() async {
    final program = state.program;
    if (program == null) return;

    final errors = _validate(program.fields);
    if (errors.isNotEmpty) {
      emit(state.copyWith(errors: errors));
      return;
    }

    emit(state.copyWith(status: HealthProgramStatus.submitting, failure: null));
    try {
      await _repository.submitProgramForm(program: program, answers: state.answers);
      // The live request takes it from here (payment, or the coach).
      emit(state.copyWith(status: HealthProgramStatus.ready, startingNew: false, answers: const {}));
    } catch (e) {
      emit(state.copyWith(
        status: HealthProgramStatus.ready,
        failure: mapExceptionToFailure(e),
      ));
    }
  }

  void startNew() => emit(state.copyWith(startingNew: true));

  Future<void> pay(String txid) async {
    final s = state.submission;
    if (s == null || txid.trim().isEmpty) return;
    emit(state.copyWith(paying: true, failure: null));
    try {
      await _repository.submitPayment(s, txid);
      emit(state.copyWith(paying: false));
    } catch (e) {
      emit(state.copyWith(paying: false, failure: mapExceptionToFailure(e)));
    }
  }

  @override
  Future<void> close() async {
    await _latest?.cancel();
    return super.close();
  }

  Map<String, String> _validate(List<DynamicFormField> fields) {
    final errors = <String, String>{};

    for (final field in fields) {
      if (!field.isRequired) continue;

      final value = state.answers[field.id];
      final isEmpty = value == null ||
          (value is String && value.trim().isEmpty) ||
          (value is List && value.isEmpty);

      if (isEmpty) errors[field.id] = AppStrings.fieldRequired;
    }

    return errors;
  }
}