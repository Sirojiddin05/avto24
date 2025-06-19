import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/asset_bundle.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NoAuthSheet extends StatelessWidget {
  final Function() onConfirm;

  const NoAuthSheet(BuildContext ctx, {super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<LanguageBloc>()),
      ],
      child: Container(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
        decoration: BoxDecoration(
          color: context.theme.appBarTheme.backgroundColor,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(16),
            topLeft: Radius.circular(16),
          ),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SheetHeadContainer(
                  color: AppColors.solitude1,
                  margin: const EdgeInsets.only(
                    top: 8,
                    bottom: 44,
                  ),
                ),
                Image.asset(
                  PackageWebp.loginVector,
                  package: AppConstants.packageImage,
                  width: context.sizeOf.width * .6,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 45.0),
                  child: Column(
                    children: [
                      Text(
                        context.localize(NavigatorLocaleKeys.login),
                        textAlign: TextAlign.center,
                        style: context.textTheme.displayLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        context.localize(NavigatorLocaleKeys.login_description),
                        textAlign: TextAlign.center,
                        style: context.textTheme.titleLarge?.copyWith(color: AppColors.eastBay),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                Row(
                  children: [
                    Expanded(
                      child: WButton(
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        color: AppColors.solitude,
                        borderRadius: 8,
                        margin: EdgeInsets.fromLTRB(16, 12, 5.5, context.padding.bottom + 10),
                        text: context.localize(NavigatorLocaleKeys.cancel),
                        textColor: AppColors.cyprus,
                        rippleColor: AppColors.cyprus.withAlpha(30),
                      ),
                    ),
                    Expanded(
                      child: WButton(
                        onTap: () {
                          Navigator.pop(context);
                          onConfirm();
                        },
                        text: context.localize(NavigatorLocaleKeys.login),
                        borderRadius: 8,
                        margin: EdgeInsets.fromLTRB(
                          5.5,
                          12,
                          16,
                          context.padding.bottom + 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Positioned(
              top: 0,
              right: 0,
              child: WScaleAnimation(
                onTap: () => Navigator.pop(context),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SvgPicture.asset(
                    PackageIcons.closeBoldGrey,
                    package: AppConstants.packageImage,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
