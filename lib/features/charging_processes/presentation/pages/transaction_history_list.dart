import 'dart:io';

import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/repositories_impl/transaction_history_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/usecases/get_single_transaction_usecase.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/bloc/transactions_bloc/transaction_history_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/check.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/payment_ckeck_sheet.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/transaction_history_loader.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/transaction_item_history.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/error_state_text.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:vibration/vibration.dart';

class TransactionHistoryList extends StatelessWidget {
  const TransactionHistoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionHistoryBloc, TransactionHistoryState>(
      builder: (context, state) {
        if (state.getTransactionHistoryStatus.isInProgress) {
          return const TransactionHistoryLoader();
        } else if (state.getTransactionHistoryStatus.isSuccess) {
          if (state.transactionHistory.isEmpty) {
            return RefreshIndicator.adaptive(
              onRefresh: () async {
                if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                  Vibration.vibrate(amplitude: 32, duration: 40);
                } else if (Platform.isIOS) {
                  HapticFeedback.lightImpact();
                }
                context.read<TransactionHistoryBloc>().add(GetTransactionHistoryEvent());
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: context.sizeOf.height - kToolbarHeight - context.padding.bottom,
                  child: Center(
                    child: EmptyStateWidget(
                      title: LocaleKeys.there_is_nothing_here_yet.tr(),
                      subtitle: LocaleKeys.there_is_nothing_here_yet.tr(),
                      icon: AppImages.emptyTransaction,
                    ),
                  ),
                ),
              ),
            );
          }
          final itemNumber = state.transactionHistory.length;
          return RefreshIndicator.adaptive(
            backgroundColor: context.colorScheme.primaryContainer,
            onRefresh: () async {
              if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                Vibration.vibrate(amplitude: 32, duration: 40);
              } else if (Platform.isIOS) {
                HapticFeedback.lightImpact();
              }
              context.read<TransactionHistoryBloc>().add(GetTransactionHistoryEvent());
            },
            child: Paginator(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom),
              paginatorStatus: FormzSubmissionStatus.success,
              itemCount: itemNumber,
              fetchMoreFunction: () {
                context.read<TransactionHistoryBloc>().add(GetMoreTransactionHistory());
              },
              hasMoreToFetch: state.fetchMore,
              itemBuilder: (ctx, index) {
                final transaction = state.transactionHistory[index];
                return TransactionHistoryItem(
                  transaction: transaction,
                  onTap: () {
                    showCupertinoModalBottomSheet(
                      context: context,
                      enableDrag: false,
                      isDismissible: false,
                      useRootNavigator: true,
                      overlayStyle: SystemUiOverlayStyle.dark.copyWith(
                        systemNavigationBarColor: context.theme.scaffoldBackgroundColor,
                        statusBarIconBrightness: Brightness.light,
                        statusBarBrightness: Brightness.dark,
                      ),
                      builder: (ctx) {
                        return Theme(
                          data: context.theme,
                          child: MultiBlocProvider(
                            providers: [
                              BlocProvider.value(
                                  value: TransactionHistoryBloc.single(
                                GetSingleTransactionUseCase(
                                  navigatorServiceLocator<TransactionHistoryRepositoryImpl>(),
                                ),
                              )..add(GetSingleTransactionEvent(transaction.id))),
                            ],
                            child: AssetBundleWrapper(
                              child: ChargingPaymentCheck(
                                body: BlocBuilder<TransactionHistoryBloc, TransactionHistoryState>(
                                  builder: (context, state) {
                                    if (state.getSingleTransactionHistoryStatus.isInProgress) {
                                      return const Center(child: CircularProgressIndicator.adaptive());
                                    }
                                    if (state.getSingleTransactionHistoryStatus.isSuccess) {
                                      return SingleChildScrollView(
                                        padding: const EdgeInsets.all(16),
                                        child: ChequeWidget(cheque: state.singleTransactionHistory),
                                      );
                                    }
                                    if (state.getSingleTransactionHistoryStatus.isFailure) {
                                      return Center(
                                        child: Text(
                                          LocaleKeys.failure_in_loading.tr(),
                                        ),
                                      );
                                    }
                                    return const SizedBox.shrink();
                                  },
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
              separatorBuilder: (ctx, index) => const SizedBox(height: 12),
            ),
          );
        } else if (state.getTransactionHistoryStatus.isFailure) {
          return const ErrorStateTextWidget();
        }
        return const SizedBox.shrink();
      },
    );
  }
}
