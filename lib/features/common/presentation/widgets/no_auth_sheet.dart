import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/asset_bundle.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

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
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 10),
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
                AssetBundleWrapper(
                  child: Image.asset(
                    AppImages.loginVector,
                    width: context.sizeOf.width * .6,
                  ),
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
                        margin: EdgeInsets.fromLTRB(0, 12, 5.5, context.padding.bottom + 10),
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
                        margin: EdgeInsets.fromLTRB(5.5, 12, 0, context.padding.bottom + 10),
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
                child: Container(
                  width: 28,
                  height: 28,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.blueBayoux.withOpacity(.5),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: DefaultAssetBundle(
                    bundle: Avto24NavigatorAssetBundle(),
                    child: SvgPicture.asset(
                      AppIcons.close,
                      colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                    ),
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
