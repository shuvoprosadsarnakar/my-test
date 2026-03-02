import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsl_flutter_template/core/constants/app_constant.dart';
import 'package:tsl_flutter_template/core/error/response_error.dart';
import 'package:tsl_flutter_template/core/state_status/base_status.dart';
import 'package:tsl_flutter_template/domain/entity/base/base_entity.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/cubits/auth_cubit.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/components/transaction_card.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/components/transaction_search_bar.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/cubits/transaction_cubit.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/cubits/transaction_state.dart';
import 'package:tsl_flutter_template/presentation/theme/base/theme_extension.dart';
import 'package:tsl_flutter_template/presentation/theme/text/app_text.dart';

class TransactionPortraitView extends StatefulWidget {
  const TransactionPortraitView({super.key});

  @override
  State<TransactionPortraitView> createState() =>
      _TransactionPortraitViewState();
}

class _TransactionPortraitViewState extends State<TransactionPortraitView> {
  final _searchController = TextEditingController();
  final _query = ValueNotifier<String>('');

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      _query.value = _searchController.text;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _query.dispose();
    super.dispose();
  }

  List<TransactionEntity> _filter(List<TransactionEntity> all, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all;
    return all
        .where((t) => t.title.toLowerCase().contains(q))
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 1,
        title: AppText.titleLarge('Transactions'),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthCubit>().logout();
            },
            icon: Icon(Icons.logout_outlined),
          ),
        ],
      ),
      body: BlocBuilder<TransactionCubit, TransactionState>(
        builder: (context, state) {
          if (state.status.isLoading) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }

          if (state.status.isFailure) {
            final error =
                (state.status as Failure<TransactionState>).responseError;
            return _ErrorView(
              error: error,
              onRetry: () =>
                  context.read<TransactionCubit>().getTransactionList(),
            );
          }

          return ValueListenableBuilder<String>(
            valueListenable: _query,
            builder: (context, query, _) {
              final filtered = _filter(state.transactions, query);

              return Column(
                children: [
                  TransactionSearchBar(controller: _searchController),

                  Expanded(
                    child: filtered.isEmpty
                        ? _EmptyView(isSearchActive: query.trim().isNotEmpty)
                        : RefreshIndicator(
                            color: colorScheme.primary,
                            onRefresh: () => context
                                .read<TransactionCubit>()
                                .getTransactionList(),
                            child: ListView.separated(
                              padding: EdgeInsets.all(
                                AppConstant.horizontalGap16,
                              ),
                              itemCount: filtered.length,
                              separatorBuilder: (_, _) =>
                                  SizedBox(height: AppConstant.verticalGap8),
                              itemBuilder: (context, index) =>
                                  TransactionCard(entity: filtered[index]),
                            ),
                          ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.isSearchActive});

  final bool isSearchActive;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSearchActive
                  ? Icons.search_off_rounded
                  : Icons.receipt_long_outlined,
              size: 64,
              color: colorScheme.outlineVariant,
            ),
            const SizedBox(height: 16),
            AppText.titleLarge(
              isSearchActive ? 'No results found' : 'No transactions yet',
            ),
            const SizedBox(height: 8),
            AppText.titleLarge(
              isSearchActive
                  ? 'Try a different search term.'
                  : 'Pull down to refresh and load transactions.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.error, required this.onRetry});

  final ResponseError error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppConstant.horizontalGap20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: colorScheme.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.wifi_off_rounded,
                size: 36,
                color: colorScheme.onErrorContainer,
              ),
            ),
            const SizedBox(height: 20),
            AppText.titleLarge(
              'Something went wrong',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: AppText.titleLarge(
                'Retry',
                color: context.colors.onPrimary,
              ),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
