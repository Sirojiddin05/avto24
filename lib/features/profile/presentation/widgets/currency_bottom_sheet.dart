import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/paginator.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_image.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_radio_tile.dart';
import 'package:i_watt_app/features/profile/data/repositories_impl/currency_repository_impl.dart';
import 'package:i_watt_app/features/profile/domain/usecases/get_currencies_usecase.dart';
import 'package:i_watt_app/features/profile/domain/usecases/set_currency_usecase.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/currency_bloc/currency_bloc.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:i_watt_app/service_locator.dart';

class CurrencyBottomSheet extends StatefulWidget {
  const CurrencyBottomSheet({super.key});

  @override
  State<CurrencyBottomSheet> createState() => _CurrencyBottomSheetState();
}

class _CurrencyBottomSheetState extends State<CurrencyBottomSheet> {
  late final CurrencyBloc currencyBloc;

  @override
  void initState() {
    super.initState();
    currencyBloc = CurrencyBloc(
      GetCurrenciesUseCase(serviceLocator<CurrencyRepositoryImpl>()),
      SetCurrencyUseCase(serviceLocator<CurrencyRepositoryImpl>()),
    )..add(const GetCurrenciesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: currencyBloc,
      child: AnnotatedRegion(
        value: SystemUiOverlayStyle.light.copyWith(
          systemNavigationBarColor: context.themedColors.whiteToCyprus,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQueryData.fromView(View.of(context)).padding.top,
          ),
          child: SheetWrapper(
            color: context.colorScheme.surface,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SheetHeaderWidget(title: LocaleKeys.currency.tr()),
                BlocConsumer<CurrencyBloc, CurrencyState>(
                  listenWhen: (o, n) => o.changeCurrencyStatus != n.changeCurrencyStatus,
                  listener: (context, state) {
                    if (state.changeCurrencyStatus.isSuccess) {
                      final user = state.user;
                      context.read<ProfileBloc>().add(
                            UpdateProfileLocally(
                              currency: user.currency,
                              balance: user.balance,
                            ),
                          );
                      Navigator.of(context, rootNavigator: true).pop(true);
                    } else if (state.changeCurrencyStatus.isFailure) {
                      Navigator.of(context, rootNavigator: true).pop();
                    }
                  },
                  builder: (context, state) {
                    final currencies = state.currencies;
                    return Flexible(
                      child: Paginator(
                        shrinkWrap: true,
                        padding: EdgeInsets.only(bottom: context.padding.bottom + 12),
                        paginatorStatus: state.getCurrencyStatus,
                        physics: const BouncingScrollPhysics(),
                        itemCount: currencies.length,
                        itemBuilder: (context, index) {
                          return WRadioTile(
                            title: '${currencies[index].name} (${currencies[index].code})',
                            value: currencies[index].code,
                            groupValue: state.currentCurrency.code,
                            icon: WImage(
                              width: 24,
                              height: 24,
                              borderRadius: BorderRadius.circular(8),
                              imageUrl: currencies[index].country.icon,
                              fit: BoxFit.cover,
                              errorWidget: SvgPicture.asset(
                                AppIcons.flagRus,
                                width: 24,
                                height: 24,
                              ),
                            ),
                            onChanged: (code) {
                              if (code != state.currentCurrency.code) {
                                context.read<CurrencyBloc>().add(SetCurrencyEvent(code));
                              }
                            },
                          );
                        },
                        separatorBuilder: (context, index) {
                          if (index == currencies.length - 1) return const SizedBox();
                          return Divider(
                            indent: 52,
                            color: context.theme.dividerColor,
                            height: 1,
                            thickness: 1,
                          );
                        },
                        fetchMoreFunction: () {
                          context.read<CurrencyBloc>().add(const GetMoreCurrenciesEvent());
                        },
                        hasMoreToFetch: state.hasMoreToFetch,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
