import '../../domain/entities/health_program.dart';
import '../../domain/entities/program_submission.dart';

abstract class FitnessRepository {
  Future<List<HealthProgram>> getPrograms();

  Future<HealthProgram> getProgram(String programId);

  /// Submits one program form.
  ///
  /// Takes the answers as a map keyed by field id — the fields are defined
  /// by the admin at runtime. They're stored with each question's text so
  /// the admin reads them as asked, even after the form changes.
  Future<void> submitProgramForm({
    required HealthProgram program,
    required Map<String, dynamic> answers,
  });

  /// The customer's latest request for [programId], live — so a payment the
  /// admin confirms opens the coach button right away.
  Stream<ProgramSubmission?> watchLatest(String programId);

  /// The Sham Cash transaction number for that request's payment.
  Future<void> submitPayment(ProgramSubmission submission, String txid);

  /// Bucket path of the Sham Cash receive QR (set in the dashboard).
  Future<String?> getShamCashQr();

  /// The specialist's WhatsApp number (digits with country code), set by
  /// the admin. Empty when not set yet.
  Future<String> getSpecialistWhatsapp();
}
