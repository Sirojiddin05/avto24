import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/enums/instructions_type.dart';
import 'package:avto_24_navigator_package/core/util/enums/language_enum.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_statuses_bloc/location_statuses_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_radio_tile.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/blocs/instructions_bloc/instructions_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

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
  late final LanguageBloc changeLanguageBloc;

  @override
  void initState() {
    super.initState();
    language = LanguageEnum.values.firstWhere(
      (element) =>
          element.locale.languageCode == StorageRepository.getString(StorageKeys.currentLanguage, defValue: 'uz'),
    );
    changeLanguageBloc = context.read<LanguageBloc>();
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
                SheetHeaderWidget(title: context.localize(NavigatorLocaleKeys.language)),
                BlocConsumer<LanguageBloc, LanguageState>(
                  listenWhen: (o, n) => o.changeLanguageStatus != n.changeLanguageStatus,
                  listener: (context, state) {
                    if (state.changeLanguageStatus.isSuccess) {
                      final languageCode = state.currentLanguage;
                      context.setLocale(Locale(state.currentLanguage));
                      context.read<ProfileBloc>().add(UpdateProfileLocally(language: languageCode));
                      context.read<AboutUsBloc>().add(GetAboutUsEvent());
                      context.read<LocationStatusesBloc>().add(GetLocationStatusesEvent());
                      context.read<InstructionsBloc>().add(GetInstructionsEvent(InstructionsType.instruction.name));
                      Navigator.of(context, rootNavigator: true).pop();
                    } else if (state.changeLanguageStatus.isFailure) {
                      Navigator.of(context, rootNavigator: true).pop();
                    }
                  },
                  builder: (context, state) {
                    return Flexible(
                      child: ListView.separated(
                        padding: EdgeInsets.only(bottom: context.padding.bottom + 12),
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: LanguageEnum.values.length,
                        itemBuilder: (context, index) {
                          return IgnorePointer(
                            ignoring: state.changeLanguageStatus.isInProgress,
                            child: WRadioTile(
                              onChanged: (v) {
                                setState(() => language = v);
                                context.read<LanguageBloc>().add(
                                      ChangeLanguage(
                                        languageCode: language.locale.languageCode,
                                      ),
                                    );
                              },
                              value: LanguageEnum.values[index],
                              groupValue: language,
                              icon: SvgPicture.asset(
                                LanguageEnum.values[index].icon(),
                                package: AppConstants.packageImage,
                              ),
                              title: LanguageEnum.values[index].title,
                            ),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
