import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../fitness/presentation/widgets/medical_notice_card.dart';
import '../../../fitness/presentation/widgets/specialist_contact.dart';
import '../../../../core/widgets/custom/custom_button.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/app_bar_bottom_border.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/services/seen_products_store.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom/custom_loading_indicator.dart';
import '../../domain/entities/product.dart';
import '../cubits/category_cubit.dart';
import '../cubits/category_state.dart';
import '../widgets/filter_chips_row.dart';
import '../widgets/products_grid.dart';
import '../../../../core/widgets/error_retry.dart';
import '../../../../core/widgets/content_width.dart';

class CategoryPage extends StatefulWidget {
  final SeenProductsStore seenProductsStore;

  const CategoryPage({super.key, required this.seenProductsStore});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  final ScrollController _scrollController = ScrollController();

  /// Products already seen before this visit. Anything new that isn't in
  /// here keeps its badge for the whole visit and loses it next time.
  final Set<String> _seenBeforeVisit = {};

  /// New products already looked up this visit — the listener fires on
  /// every state change (refresh, next page), each product is checked once.
  final Set<String> _checked = {};

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<CategoryCubit>().load();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  /// Fires one screen ahead of the bottom so the next batch is usually
  /// ready before the user gets there. The cubit guards against duplicate
  /// requests, so a burst of scroll events is harmless.
  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - AppConstants.loadMoreThreshold) {
      context.read<CategoryCubit>().loadMore();
    }
  }

  /// Decided the first time a card is built this visit, straight from the
  /// store — not from a state listener, which a cached first emission could
  /// slip past and leave every product looking new forever. The badge stays
  /// for this visit and is gone the next time.
  bool _shouldShowNewBadge(Product product) {
    if (!product.isNew) return false;
    if (_checked.add(product.id)) {
      if (widget.seenProductsStore.hasSeen(product.id)) _seenBeforeVisit.add(product.id);
      _pendingSeen.add(product.id);
      _flushSeenSoon();
    }
    return !_seenBeforeVisit.contains(product.id);
  }

  final Set<String> _pendingSeen = {};
  bool _flushScheduled = false;

  /// One write after the frame, however many new cards were built in it.
  void _flushSeenSoon() {
    if (_flushScheduled) return;
    _flushScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _flushScheduled = false;
      widget.seenProductsStore.markSeen(_pendingSeen.toList());
      _pendingSeen.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWine,
        elevation: 0,
        bottom: const AppBarBottomBorder(),
        centerTitle: true,
        title: BlocBuilder<CategoryCubit, CategoryState>(
          buildWhen: (previous, current) => previous.category != current.category,
          builder: (context, state) => Text(
            state.category?.name ?? '',
            style: AppTextStyles.heading2,
          ),
        ),
      ),
      body: ContentWidth(
        child: BlocConsumer<CategoryCubit, CategoryState>(
        listener: (context, state) {
          if (state.failure != null && state.status != CategoryStatus.failure) {
            AppSnackbar.error(context, state.failure!.message);
          }
        },
        builder: (context, state) {
          if (state.status == CategoryStatus.loading || state.status == CategoryStatus.initial) {
            return const CustomLoadingIndicator();
          }

          if (state.status == CategoryStatus.failure) {
            return ErrorRetry(failure: state.failure, onRetry: () => context.read<CategoryCubit>().load(forceRefresh: true));
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.category?.showSpecialist ?? false)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppConstants.spacingMd, AppConstants.spacingMd, AppConstants.spacingMd, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const MedicalNoticeCard(message: AppStrings.supplementsNotice, icon: Icons.info_outline),
                      const SizedBox(height: AppConstants.spacingSm),
                      CustomButton(
                        label: AppStrings.askSpecialist,
                        icon: Icons.chat_outlined,
                        width: double.infinity,
                        onPressed: () => SpecialistContact.open(context),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: AppConstants.spacingSm),
              FilterChipsRow(
                filters: state.category?.filters ?? const [],
                selectedFilterId: state.selectedFilterId,
                onFilterSelected: (filterId) =>
                    context.read<CategoryCubit>().selectFilter(filterId),
              ),
              const SizedBox(height: AppConstants.spacingMd),
              Expanded(
                child: state.isFiltering
                    ? const CustomLoadingIndicator()
                    : RefreshIndicator(
                  onRefresh: () => context.read<CategoryCubit>().load(forceRefresh: true),
                  child: CustomScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      if (state.products.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              AppStrings.noResultsFound,
                              style: AppTextStyles.body
                                  .copyWith(color: AppColors.textSecondary),
                            ),
                          ),
                        )
                      else ...[
                        SliverPadding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.spacingMd,
                          ),
                          sliver: ProductsSliverGrid(
                            products: state.products,
                            shouldShowNewBadge: _shouldShowNewBadge,
                            onProductTap: (product) =>
                                context.push(RouteNames.productPath(product.id)),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(AppConstants.spacingLg),
                            child: state.isLoadingMore
                                ? const CustomLoadingIndicator()
                                : const SizedBox.shrink(),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      ),
    );
  }
}