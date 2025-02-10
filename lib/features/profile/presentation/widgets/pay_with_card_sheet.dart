import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/info_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/credit_cards_bloc/credit_cards_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/payments_bloc/payments_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/credit_card_item.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

showPayWithCardSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<PaymentBloc>()),
        BlocProvider.value(value: context.read<CreditCardsBloc>()),
        BlocProvider.value(value: context.read<ProfileBloc>()),
      ],
      child: Theme(data: context.theme, child: const PayWithCardSheet()),
    ),
  );
}

class PayWithCardSheet extends StatefulWidget {
  const PayWithCardSheet({super.key});

  @override
  State<PayWithCardSheet> createState() => _PayWithCardSheetState();
}

class _PayWithCardSheetState extends State<PayWithCardSheet> {
  late final PaymentBloc paymentsBloc;

  @override
  void initState() {
    super.initState();
    paymentsBloc = BlocProvider.of<PaymentBloc>(context);
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: BlocBuilder<CreditCardsBloc, CreditCardsState>(
        buildWhen: (previous, current) =>
            previous.creditCards != current.creditCards || previous.getCreditCardsStatus != current.getCreditCardsStatus,
        builder: (context, creditCards) {
          return SheetWrapper(
            margin: EdgeInsets.only(top: MediaQueryData.fromView(View.of(context)).padding.top),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SheetHeaderWidget(title: context.localize(NavigatorLocaleKeys.payment)),
                Flexible(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                      child: BlocBuilder<PaymentBloc, PaymentState>(
                        buildWhen: (p, c) => p.selectUserCardId != c.selectUserCardId,
                        builder: (context, paymentState) {
                          return Column(
                            children: [
                              if (creditCards.getCreditCardsStatus.isInProgress) ...{
                                const Padding(
                                  padding: EdgeInsets.all(32),
                                  child: Center(
                                    child: CircularProgressIndicator.adaptive(),
                                  ),
                                )
                              } else if (creditCards.getCreditCardsStatus.isSuccess) ...{
                                if (creditCards.creditCards.isNotEmpty) ...{
                                  ...List.generate(creditCards.creditCards.length, (index) {
                                    final card = creditCards.creditCards[index];
                                    return CreditCardItem(
                                      card: card,
                                      editing: true,
                                      selectedId: paymentState.selectUserCardId,
                                      onTap: () {
                                        paymentsBloc.add(SelectUserCardEvent(id: card.id));
                                      },
                                    );
                                  }),
                                } else ...{
                                  Center(
                                    child: EmptyStateWidget(
                                      icon: AppImages.creditCards,
                                      title: context.localize(NavigatorLocaleKeys.you_dont_have_a_card),
                                      subtitle: context.localize(NavigatorLocaleKeys.add_your_card_to_make_payment),
                                    ),
                                  )
                                },
                              } else if (creditCards.getCreditCardsStatus.isFailure) ...{
                                Padding(
                                  padding: const EdgeInsets.all(32),
                                  child: Center(
                                    child: Text(context.localize(NavigatorLocaleKeys.failure_in_loading)),
                                  ),
                                )
                              },
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
                BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    return InfoContainer(
                      margin: const EdgeInsets.fromLTRB(16, 6, 16, 36),
                      color: AppColors.amaranth.withOpacity(0.1),
                      icon: AppIcons.debtIcon,
                      title: context.localize(NavigatorLocaleKeys.you_have_debt_of_amount),
                      titleTextStyle: context.textTheme.labelMedium?.copyWith(color: AppColors.cyprus),
                      infoText: '${state.user.balance} UZS',
                      infoTextStyle: context.textTheme.headlineMedium?.copyWith(color: AppColors.amaranth),
                    );
                  },
                ),
                BlocConsumer<PaymentBloc, PaymentState>(
                  listenWhen: (p, c) => p.payWithCardStatus != c.payWithCardStatus,
                  listener: (context, paymentState) {
                    if (paymentState.payWithCardStatus.isFailure) {
                      context.showPopUp(context, PopUpStatus.failure, message: paymentState.payWithCardError);
                    } else if (paymentState.payWithCardStatus.isSuccess) {
                      Navigator.pop(context);
                      context.read<ProfileBloc>().add(GetUserData());
                      context.showPopUp(
                        context,
                        PopUpStatus.success,
                        message: context.readLocalize(NavigatorLocaleKeys.top_up_was_successful),
                      );
                    }
                  },
                  builder: (context, state) {
                    return WButton(
                      text: context.localize(NavigatorLocaleKeys.pay),
                      isLoading: state.payWithCardStatus.isInProgress,
                      isDisabled: state.selectUserCardId == -1,
                      margin: EdgeInsets.fromLTRB(16, 0, 16, 12 + context.padding.bottom),
                      onTap: () {
                        final amount = context.read<ProfileBloc>().state.user.balance.replaceAll('-', ' ');
                        print('on amount: $amount');
                        paymentsBloc.add(PayWithCard(amount: amount));
                      },
                    );
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
