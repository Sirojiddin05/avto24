import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/text_formatters/thousands_text_editing_formatters.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/credit_cards_bloc/credit_cards_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/payments_bloc/payments_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/add_card_bottom_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/add_card_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/balance_message.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/credit_card_item.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/sum_suggestion.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class TopUpBottomSheet extends StatefulWidget {
  const TopUpBottomSheet({super.key});

  @override
  State<TopUpBottomSheet> createState() => _TopUpBottomSheetState();
}

class _TopUpBottomSheetState extends State<TopUpBottomSheet> with WidgetsBindingObserver, TickerProviderStateMixin {
  late final TextEditingController amountController;
  late final PaymentBloc paymentsBloc;
  late int selectedCardId;
  final List<String> sumSuggestions = ['50 000', '120 000', '250 000'];

  @override
  void initState() {
    super.initState();
    paymentsBloc = BlocProvider.of<PaymentBloc>(context);
    selectedCardId = paymentsBloc.state.selectUserCardId;
    amountController = TextEditingController()
      ..addListener(() {
        paymentsBloc.add(SavePaymentSumEvent(amountController.text.replaceAll(" ", "")));
      });
    amountController.text = sumSuggestions[0];
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: WKeyboardDismisser(
        child: AnnotatedRegion(
          value: SystemUiOverlayStyle.light.copyWith(
            systemNavigationBarColor: context.themedColors.whiteToCyprus,
          ),
          child: Scaffold(
            backgroundColor: context.themedColors.whiteToCyprusO8,
            body: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PresentSheetHeader(
                  title: context.localize(NavigatorLocaleKeys.top_up),
                  isTitleCentered: false,
                  onCloseTap: () => Navigator.pop(context),
                ),
                Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
                const SizedBox(height: 16),
                const BalanceMessage(isMain: false),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                          child: DefaultTextField(
                            title: context.localize(NavigatorLocaleKeys.input_the_sum),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              ThousandsSeparatorInputFormatter(),
                            ],
                            onChanged: (value) {},
                            hintText: '0',
                            keyboardType: TextInputType.number,
                            controller: amountController,
                            suffixMaxWidth: 62,
                            suffix: Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Text(
                                "UZS",
                                style: context.textTheme.headlineLarge!.copyWith(color: AppColors.darkGray),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16, bottom: 20),
                          child: Row(
                            children: List.generate(3, (index) {
                              return SumSuggestion(
                                sum: sumSuggestions[index],
                                onTap: () {
                                  amountController.text = sumSuggestions[index];
                                },
                              );
                            }),
                          ),
                        ),
                        Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
                        BlocBuilder<CreditCardsBloc, CreditCardsState>(
                          buildWhen: (p, c) =>
                              p.getCreditCardsStatus != c.getCreditCardsStatus || p.creditCards != c.creditCards,
                          builder: (context, creditCards) {
                            return Padding(
                              padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                              child: Column(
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
                                          selectedId: selectedCardId,
                                          onTap: () {
                                            setState(() {
                                              selectedCardId = card.id;
                                            });
                                            paymentsBloc.add(SelectUserCardEvent(id: card.id));
                                          },
                                        );
                                      }),
                                    } else ...{
                                      Padding(
                                        padding: const EdgeInsets.only(top: 16),
                                        child: EmptyStateWidget(
                                          icon: AppImages.creditCards,
                                          title: context.localize(NavigatorLocaleKeys.you_dont_have_a_card),
                                          subtitle: context.localize(NavigatorLocaleKeys.add_your_card_to_make_payment),
                                        ),
                                      )
                                    },
                                    AddCardButton(
                                      onTap: () {
                                        showCupertinoModalBottomSheet(
                                          context: context,
                                          useRootNavigator: true,
                                          overlayStyle: SystemUiOverlayStyle.dark.copyWith(
                                            statusBarIconBrightness: Brightness.light,
                                            statusBarBrightness: Brightness.dark,
                                            systemNavigationBarColor: AppColors.white,
                                          ),
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                                          ),
                                          builder: (ctx) => MultiBlocProvider(
                                            providers: [
                                              BlocProvider.value(value: context.read<CreditCardsBloc>()),
                                              BlocProvider.value(value: context.read<PaymentBloc>()),
                                            ],
                                            child: Theme(
                                              data: context.theme,
                                              child: const AddCardBottomSheet(),
                                            ),
                                          ),
                                        );
                                      },
                                    )
                                  } else if (creditCards.getCreditCardsStatus.isFailure) ...{
                                    Padding(
                                      padding: const EdgeInsets.all(32),
                                      child: Center(
                                        child: Text(context.localize(NavigatorLocaleKeys.failure_in_loading)),
                                      ),
                                    )
                                  },
                                ],
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
            bottomNavigationBar: BlocConsumer<PaymentBloc, PaymentState>(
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
              builder: (context, paymentState) {
                return WButton(
                  text: context.localize(NavigatorLocaleKeys.top_up),
                  isLoading: paymentState.payWithCardStatus.isInProgress,
                  margin: EdgeInsets.fromLTRB(16, 0, 16, context.padding.bottom + context.viewInsets.bottom + 16),
                  isDisabled: paymentState.amount.isEmpty || paymentState.selectUserCardId == -1,
                  onTap: () async {
                    paymentsBloc.add(const PayWithCard());
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }
}
