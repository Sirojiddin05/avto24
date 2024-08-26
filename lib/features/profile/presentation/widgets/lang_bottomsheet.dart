import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/enums/language_enum.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:i_watt_app/features/common/domain/usecases/change_language_usecase.dart';
import 'package:i_watt_app/features/common/presentation/widgets/common_loader_dialog.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_radio_tile.dart';
import 'package:i_watt_app/features/profile/data/repositories_impl/change_language_repository_impl.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:i_watt_app/service_locator.dart';

class LanguageBottomSheet extends StatefulWidget {
  final VoidCallback? onConfirm;

  const LanguageBottomSheet({
    this.onConfirm,
    super.key,
  });

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  late LanguageEnum language;
  late final ChangeLanguageBloc changeLanguageBloc;

  @override
  void initState() {
    super.initState();
    language = LanguageEnum.values.firstWhere(
      (element) =>
          element.locale.languageCode == StorageRepository.getString(StorageKeys.currentLanguage, defValue: 'ru'),
    );
    changeLanguageBloc = ChangeLanguageBloc(ChangeLanguageUseCase(serviceLocator<ChangeLanguageRepositoryImpl>()));
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarColor: context.themedColors.whiteToCyprus,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQueryData.fromView(View.of(context)).padding.top,
        ),
        child: BlocProvider.value(
          value: changeLanguageBloc,
          child: SheetWrapper(
            color: context.colorScheme.surface,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SheetHeaderWidget(title: LocaleKeys.language.tr()),
                BlocConsumer<ChangeLanguageBloc, ChangeLanguageState>(
                  listenWhen: (o, n) => o.changeLanguageStatus != n.changeLanguageStatus,
                  listener: (context, state) {
                    if (state.changeLanguageStatus.isSuccess) {
                      final languageCode = language.locale.languageCode;
                      context.read<ProfileBloc>().add(UpdateProfileLocally(language: languageCode));
                      Navigator.of(context, rootNavigator: true).pop();
                    } else if (state.changeLanguageStatus.isFailure) {
                      Navigator.of(context, rootNavigator: true).pop();
                    }
                  },
                  builder: (context, state) {
                    return Flexible(
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: LanguageEnum.values.length,
                        itemBuilder: (context, index) {
                          return WRadioTile(
                            onChanged: (v) {
                              setState(() => language = v);
                              context.read<ChangeLanguageBloc>().add(
                                    ChangeLanguage(
                                      languageCode: language.locale.languageCode,
                                      context: context,
                                    ),
                                  );
                            },
                            value: LanguageEnum.values[index],
                            groupValue: language,
                            icon: SvgPicture.asset(LanguageEnum.values[index].icon),
                            title: LanguageEnum.values[index].title,
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Divider(
                            indent: 52,
                            color: context.theme.dividerColor,
                            height: 1,
                            thickness: 1,
                          );
                        },
                      ),
                    );
                  },
                ),
                SizedBox(height: context.padding.bottom + 12),
                // BlocConsumer<ChangeLanguageBloc, ChangeLanguageState>(
                //   builder: (context, state) {
                //     return WButton(
                //       text: getButtonText(),
                //       margin: EdgeInsets.fromLTRB(16, 12, 16, context.padding.bottom + 16),
                //       isLoading: state.changeLanguageStatus.isInProgress,
                //       onTap: () async {},
                //     );
                //   },
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
