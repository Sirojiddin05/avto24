import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/business_bottom_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IsMyCompanyComponent extends StatefulWidget {
  final String companyId;
  final EdgeInsets? margin;
  final ValueNotifier<bool> isMyCompany;

  const IsMyCompanyComponent({
    required this.companyId,
    this.margin,
    required this.isMyCompany,
    super.key,
    r,
  });

  @override
  State<IsMyCompanyComponent> createState() => _IsMyCompanyComponentState();
}

class _IsMyCompanyComponentState extends State<IsMyCompanyComponent> {
  /// --- Methods ---

  Future<void> onTapNo() async {
    widget.isMyCompany.value = false;
    await StorageRepository.putBool(key: widget.companyId, value: false);
  }

  void openControlBottomSheet() => showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (ctx) => MultiBlocProvider(
          providers: [
            BlocProvider.value(value: context.read<AboutUsBloc>()),
            BlocProvider.value(value: context.read<LanguageBloc>())
          ],
          child: BusinessBottomSheet(compaynId: widget.companyId),
        ),
      );

  void onTapTes() async {
    openControlBottomSheet();
    await StorageRepository.putBool(key: widget.companyId, value: false);
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: widget.isMyCompany,
        builder: (context, isMy, child) {
          return AnimatedCrossFade(
            secondChild:  SizedBox(width: context.sizeOf.width-32),
            firstChild: Container(
                width: double.maxFinite,
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
                margin: widget.margin,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: AppColors.componentShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.localize(NavigatorLocaleKeys.are_you_owner_company),
                      style: context.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.localize(NavigatorLocaleKeys.leave_request_owner),
                      style: context.textTheme.labelMedium!.copyWith(
                        color: AppColors.tangaroa,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(
                        child: WButton(
                          height: 36,
                          onTap: onTapNo,
                          textColor: AppColors.black,
                          color: AppColors.lavender,
                          text: context.localize(NavigatorLocaleKeys.no),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: WButton(
                          height: 36,
                          onTap: onTapTes,
                          text: context.localize(NavigatorLocaleKeys.yes),
                        ),
                      )
                    ])
                  ],
                )),
            crossFadeState: isMy ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            duration: const Duration(milliseconds: 300),
          );
        },
      );
}
