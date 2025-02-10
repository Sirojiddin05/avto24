import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/credit_cards_bloc/credit_cards_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/payments_bloc/payments_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/balance_info_item.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/pay_with_card_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/top_up_bottom_sheet.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class BalanceMessage extends StatelessWidget {
  final bool isMain;
  final EdgeInsets margin;

  const BalanceMessage({
    super.key,
    this.isMain = true,
    this.margin = const EdgeInsets.symmetric(horizontal: 12),
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (p, c) {
        final balanceChanged = p.user.balance != c.user.balance;
        final currencyChanged = p.user.currency.code != c.user.currency.code;
        return balanceChanged || currencyChanged;
      },
      builder: (context, state) {
        if (!state.user.balance.contains('-')) {
          return Padding(
            padding: margin,
            child: BalanceInfoItem(
              balance: state.user.balance,
              isMain: isMain,
              onTap: () {
                showCustomAdaptiveDialog(
                  context,
                  title: context.readLocalize(NavigatorLocaleKeys.attention),
                  description: context.readLocalize(NavigatorLocaleKeys.balance_usage),
                  cancelText: context.readLocalize(NavigatorLocaleKeys.cancel),
                  confirmText: context.readLocalize(NavigatorLocaleKeys.resume),
                  onConfirm: () {
                    showCupertinoModalBottomSheet(
                      context: context,
                      useRootNavigator: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                      ),
                      overlayStyle: SystemUiOverlayStyle.dark.copyWith(
                        statusBarIconBrightness: Brightness.light,
                        statusBarBrightness: Brightness.dark,
                        systemNavigationBarColor: AppColors.white,
                      ),
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<PaymentBloc>()),
                          BlocProvider.value(value: context.read<ProfileBloc>()),
                          BlocProvider.value(value: context.read<CreditCardsBloc>()),
                        ],
                        child: Theme(data: context.theme, child: const TopUpBottomSheet()),
                      ),
                    );
                  },
                );
              },
            ),
          );
        } else {
          return Padding(
            padding: margin,
            child: WCustomTappableButton(
              onTap: () {
                showPayWithCardSheet(context);
              },
              borderRadius: isMain
                  ? const BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    )
                  : BorderRadius.circular(12),
              rippleColor: AppColors.white.withAlpha(50),
              child: Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: AppColors.amaranth,
                  borderRadius: isMain
                      ? const BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        )
                      : BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.localize(NavigatorLocaleKeys.you_have_a_debt_of),
                      style: context.textTheme.labelMedium?.copyWith(
                        color: AppColors.white.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${state.user.balance} UZS',
                      style: context.textTheme.headlineMedium?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
