import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/amount_format.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/exchange_rates_repository.dart';
import '../../domain/currency.dart';
import '../cubits/currency_cubit.dart';
import '../cubits/currency_state.dart';

/// The converter — on its own page and in the sheet from checkout and
/// product pages. The result leads; the shop's rate is filled in, and the
/// customer may keep their own.
class CurrencyForm extends StatelessWidget {
  final double? initialAmount;

  const CurrencyForm({super.key, this.initialAmount});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => CurrencyCubit(GetIt.instance<ExchangeRatesRepository>(), initialUsd: initialAmount)..load(),
        child: const _CurrencyView(),
      );
}

class _CurrencyView extends StatefulWidget {
  const _CurrencyView();

  @override
  State<_CurrencyView> createState() => _CurrencyViewState();
}

class _CurrencyViewState extends State<_CurrencyView> {
  late final _amount = TextEditingController(text: _format(context.read<CurrencyCubit>().state.amount, 2));

  static String _format(double? v, int decimals) => v == null ? '' : AmountFormat.format(v, maxDecimals: decimals);

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CurrencyCubit>();
    return BlocConsumer<CurrencyCubit, CurrencyState>(
      // A swap carries the result over into the field.
      listenWhen: (a, b) => a.fromUsd != b.fromUsd,
      listener: (_, s) => _amount.text = _format(s.amount, s.inputDecimals),
      builder: (context, s) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ResultCard(state: s),
          const SizedBox(height: AppConstants.spacingMd),
          _CurrencyChips(selected: s.currency, onSelected: cubit.setCurrency),
          const SizedBox(height: AppConstants.spacingMd),
          _AmountCard(
            controller: _amount,
            state: s,
            onChanged: (t) => cubit.setAmount(AmountFormat.parse(t)),
            onSwap: cubit.swap,
          ),
          const SizedBox(height: AppConstants.spacingMd),
          _RateCard(state: s, onEdit: () => _editRate(context, s), onReset: () => cubit.setOwnRate(null)),
        ],
      ),
    );
  }

  Future<void> _editRate(BuildContext context, CurrencyState s) async {
    final rate = await showDialog<double>(context: context, builder: (_) => _RateDialog(state: s));
    if (rate != null && context.mounted) await context.read<CurrencyCubit>().setOwnRate(rate);
  }
}

/// The answer, big and gold, with copy.
class _ResultCard extends StatelessWidget {
  final CurrencyState state;

  const _ResultCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final result = state.result;
    final symbol = state.fromUsd ? state.currency.symbol : '\$';
    final text = AmountFormat.format(result ?? 0, maxDecimals: state.resultDecimals);
    return SurfaceCard(
      gradient: AppColors.emberDarkGradient,
      borderColor: AppColors.gold,
      radius: AppConstants.radiusLg,
      padding: const EdgeInsets.all(AppConstants.spacingLg),
      child: Column(
        children: [
          Text(
            state.fromUsd ? AppStrings.resultIn(state.currency.label) : AppStrings.resultInUsd,
            style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Row(
            children: [
              const SizedBox(width: AppConstants.minTouchTarget),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text.rich(
                    TextSpan(children: [
                      TextSpan(text: text),
                      TextSpan(text: '  $symbol', style: AppTextStyles.heading2.copyWith(color: AppColors.goldLight)),
                    ]),
                    style: AppTextStyles.heading1.copyWith(fontSize: 40, color: result == null ? AppColors.textDisabled : AppColors.gold),
                  ),
                ),
              ),
              IconButton(
                tooltip: AppStrings.copy,
                icon: const Icon(Icons.copy_rounded, size: AppConstants.iconMd, color: AppColors.gold),
                onPressed: result == null
                    ? null
                    : () {
                        Clipboard.setData(ClipboardData(text: text));
                        AppSnackbar.info(context, AppStrings.copied);
                      },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CurrencyChips extends StatelessWidget {
  final Currency selected;
  final ValueChanged<Currency> onSelected;

  const _CurrencyChips({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppConstants.spacingSm,
      runSpacing: AppConstants.spacingSm,
      children: [
        for (final c in Currency.values)
          ChoiceChip(
            label: Text('${c.symbol}  ${c.label}'),
            selected: c == selected,
            showCheckmark: false,
            onSelected: (_) => onSelected(c),
            backgroundColor: AppColors.surfaceElevated,
            selectedColor: AppColors.goldDark,
            side: BorderSide(color: c == selected ? AppColors.gold : AppColors.border),
            labelStyle: AppTextStyles.caption.copyWith(color: c == selected ? AppColors.goldLight : AppColors.textSecondary),
          ),
      ],
    );
  }
}

/// What the customer types, the direction, and the button that flips it.
class _AmountCard extends StatelessWidget {
  final TextEditingController controller;
  final CurrencyState state;
  final ValueChanged<String> onChanged;
  final VoidCallback onSwap;

  const _AmountCard({required this.controller, required this.state, required this.onChanged, required this.onSwap});

  @override
  Widget build(BuildContext context) {
    final from = state.fromUsd ? AppStrings.usdLabel : state.currency.label;
    final to = state.fromUsd ? state.currency.label : AppStrings.usdLabel;
    return SurfaceCard(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.convertFromTo(from, to), style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
                TextField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [ThousandsInputFormatter()],
                  style: AppTextStyles.heading2.copyWith(color: AppColors.textPrimary),
                  onChanged: onChanged,
                  decoration: InputDecoration(
                    hintText: '0',
                    suffixText: state.fromUsd ? '\$' : state.currency.symbol,
                    suffixStyle: AppTextStyles.body.copyWith(color: AppColors.gold),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.spacingSm),
          IconButton.outlined(
            tooltip: AppStrings.swapDirection,
            onPressed: onSwap,
            style: IconButton.styleFrom(side: const BorderSide(color: AppColors.gold)),
            icon: const Icon(Icons.swap_vert_rounded, color: AppColors.gold),
          ),
        ],
      ),
    );
  }
}

/// The rate in use, whose it is, and how to change it.
class _RateCard extends StatelessWidget {
  final CurrencyState state;
  final VoidCallback onEdit;
  final VoidCallback onReset;

  const _RateCard({required this.state, required this.onEdit, required this.onReset});

  @override
  Widget build(BuildContext context) {
    final rate = state.rate;
    final source = state.isOwnRate
        ? AppStrings.ownRate
        : switch (state.updatedAt) {
            final d? => AppStrings.shopRateUpdated(DateFormat('yyyy/MM/dd').format(d)),
            null => AppStrings.shopRate,
          };
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingMd, vertical: AppConstants.spacingSm),
      child: Row(
        children: [
          const Icon(Icons.trending_up_rounded, color: AppColors.gold, size: AppConstants.iconMd),
          const SizedBox(width: AppConstants.spacingSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rate == null
                      ? AppStrings.noRateYet
                      : '1 \$ = ${AmountFormat.format(rate, maxDecimals: 4)} ${state.currency.symbol}',
                  style: AppTextStyles.body,
                ),
                if (rate != null) Text(source, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
              ],
            ),
          ),
          if (state.isOwnRate && state.shopRates.containsKey(state.currency))
            TextButton(onPressed: onReset, child: const Text(AppStrings.useShopRate)),
          TextButton(onPressed: onEdit, child: Text(rate == null ? AppStrings.enterRate : AppStrings.editRate)),
        ],
      ),
    );
  }
}

class _RateDialog extends StatefulWidget {
  final CurrencyState state;

  const _RateDialog({required this.state});

  @override
  State<_RateDialog> createState() => _RateDialogState();
}

class _RateDialogState extends State<_RateDialog> {
  late final _rate = TextEditingController(
    text: widget.state.rate == null ? '' : AmountFormat.format(widget.state.rate!, maxDecimals: 2),
  );

  @override
  void dispose() {
    _rate.dispose();
    super.dispose();
  }

  void _submit() {
    final rate = AmountFormat.parse(_rate.text);
    if (rate != null && rate > 0) Navigator.pop(context, rate);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surfaceWine,
      title: Text(AppStrings.exchangeRate, style: AppTextStyles.heading2),
      content: TextField(
        controller: _rate,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [ThousandsInputFormatter()],
        style: AppTextStyles.body,
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          prefixText: '1 \$ =  ',
          suffixText: widget.state.currency.symbol,
          helperText: AppStrings.ownRateHint,
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text(AppStrings.cancel)),
        TextButton(onPressed: _submit, child: const Text(AppStrings.save)),
      ],
    );
  }
}
