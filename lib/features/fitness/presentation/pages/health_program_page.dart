import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bar_bottom_border.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/custom/custom_button.dart';
import '../../../../core/widgets/custom/custom_loading_indicator.dart';
import '../cubits/health_program_cubit.dart';
import '../cubits/health_program_state.dart';
import '../widgets/dynamic_form_field_widget.dart';
import '../widgets/program_intro_view.dart';
import '../widgets/program_payment_view.dart';
import '../../../../core/widgets/error_retry.dart';
import '../../../../core/widgets/content_width.dart';

/// One screen for every supervised program.
///
/// Body management, yoga, pilates and nutrition differ only in copy,
/// fields and which coach they reach — so they share this page and are
/// distinguished by the program id in the route. A fifth program is a data
/// entry, not a new screen.
class HealthProgramPage extends StatefulWidget {
  const HealthProgramPage({super.key});

  @override
  State<HealthProgramPage> createState() => _HealthProgramPageState();
}

class _HealthProgramPageState extends State<HealthProgramPage> {
  /// Every visit starts on the intro page — it carries the payment terms.
  bool _introDone = false;

  @override
  void initState() {
    super.initState();
    context.read<HealthProgramCubit>().load();
  }

  Future<void> _openWhatsapp(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;

    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      AppSnackbar.error(context, AppStrings.somethingWentWrong);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWine,
        elevation: 0,
        centerTitle: true,
        bottom: const AppBarBottomBorder(),
        title: BlocBuilder<HealthProgramCubit, HealthProgramState>(
          buildWhen: (previous, current) => previous.program != current.program,
          builder: (context, state) =>
              Text(state.program?.title ?? '', style: AppTextStyles.heading2),
        ),
      ),
      body: ContentWidth(
        maxWidth: 760,
        child: BlocConsumer<HealthProgramCubit, HealthProgramState>(
        listenWhen: (previous, current) =>
        previous.status != current.status || previous.failure != current.failure,
        listener: (context, state) {
          if (state.failure != null) {
            AppSnackbar.error(context, state.failure!.message);
          }
        },
        builder: (context, state) {
          if (state.status == HealthProgramStatus.loading ||
              state.status == HealthProgramStatus.initial ||
              (state.program != null && !state.submissionLoaded)) {
            return const CustomLoadingIndicator();
          }

          final program = state.program;
          if (program == null) {
            return ErrorRetry(failure: state.failure, onRetry: () => context.read<HealthProgramCubit>().load());
          }

          // Her latest request decides the step: pay, wait for the admin to
          // confirm the payment, or reach the coach (only once it's paid).
          final cubit = context.read<HealthProgramCubit>();
          switch (state.step) {
            case ProgramStep.payment:
              return ProgramPaymentView(
                submission: state.submission!,
                shamCashQr: state.shamCashQr,
                paying: state.paying,
                onPay: cubit.pay,
              );
            case ProgramStep.waiting:
              return const _StatusView(
                icon: Icons.hourglass_top_rounded,
                title: AppStrings.programPayWaiting,
                body: AppStrings.programPayWaitingBody,
              );
            case ProgramStep.coach:
              return _StatusView(
                icon: Icons.check,
                title: AppStrings.programSubmitted,
                body: AppStrings.contactCoachBody,
                action: CustomButton(
                  label: AppStrings.contactCoachTitle,
                  icon: Icons.chat_outlined,
                  width: double.infinity,
                  onPressed: () => _openWhatsapp(program.coachWhatsappUrl),
                ),
                onNew: () {
                  _introDone = false;
                  cubit.startNew();
                },
              );
            case ProgramStep.form:
              break;
          }

          if (program.hasIntroPage && !_introDone) {
            return ProgramIntroView(program: program, onContinue: () => setState(() => _introDone = true));
          }

          final isSubmitting = state.status == HealthProgramStatus.submitting;

          return ListView(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            children: [
              if (program.hasIntroPage)
                Row(
                  children: [
                    Expanded(
                      child: Text(AppStrings.programFormStep,
                          style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
                    ),
                    TextButton.icon(
                      onPressed: () => setState(() => _introDone = false),
                      icon: const Icon(Icons.info_outline_rounded, size: AppConstants.iconSm),
                      label: const Text(AppStrings.programAboutLink),
                    ),
                  ],
                )
              else
                Text(program.intro, style: AppTextStyles.body.copyWith(color: AppColors.textSecondary, height: 1.8)),
              const SizedBox(height: AppConstants.spacingMd),

              ...program.fields.map(
                    (field) => DynamicFormFieldWidget(
                  key: ValueKey(field.id),
                  field: field,
                  value: state.answers[field.id],
                  error: state.errors[field.id],
                  enabled: !isSubmitting,
                  onChanged: (value) =>
                      context.read<HealthProgramCubit>().updateAnswer(field.id, value),
                ),
              ),

              const SizedBox(height: AppConstants.spacingMd),
              CustomButton(
                label: AppStrings.programSubmit,
                icon: Icons.send_outlined,
                width: double.infinity,
                isLoading: isSubmitting,
                onPressed: () => context.read<HealthProgramCubit>().submit(),
              ),
              const SizedBox(height: AppConstants.spacingLg),
            ],
          );
        },
      ),
      ),
    );
  }
}

/// A step without a form: waiting for the payment check, or done with the
/// coach button. [onNew] offers a fresh request.
class _StatusView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Widget? action;
  final VoidCallback? onNew;

  const _StatusView({required this.icon, required this.title, required this.body, this.action, this.onNew});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingMd),
              decoration: BoxDecoration(
                gradient: AppColors.emberGradient,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold, width: AppConstants.borderThin),
              ),
              child: Icon(icon, size: AppConstants.iconLg, color: AppColors.goldLight),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            Text(title, style: AppTextStyles.heading2, textAlign: TextAlign.center),
            const SizedBox(height: AppConstants.spacingSm),
            Text(body,
                style: AppTextStyles.body.copyWith(color: AppColors.textSecondary, height: 1.8), textAlign: TextAlign.center),
            if (action != null) ...[const SizedBox(height: AppConstants.spacingXl), action!],
            if (onNew != null) ...[
              const SizedBox(height: AppConstants.spacingSm),
              TextButton(onPressed: onNew, child: const Text(AppStrings.programNewRequest)),
            ],
          ],
        ),
      ),
    );
  }
}
