import 'dart:io';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/app_bar_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/error_state_text.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:url_launcher/url_launcher_string.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: AnnotatedRegion(
        value: SystemUiOverlayStyle.dark.copyWith(
          systemNavigationBarColor: context.theme.scaffoldBackgroundColor,
        ),
        child: Scaffold(
          appBar: AppBarWrapper(
            hasBackButton: true,
            title: context.localize(NavigatorLocaleKeys.about_us),
            subtitle: MyFunctions.getCurrentVersionSync().replaceAll('V ', 'Version '),
          ),
          body: BlocBuilder<AboutUsBloc, AboutUsState>(
            builder: (context, state) {
              if (state.getAboutUsStatus.isInitial) {
                context.read<AboutUsBloc>().add(GetAboutUsEvent());
              } else if (state.getAboutUsStatus.isInProgress) {
                return const Center(child: CircularProgressIndicator.adaptive());
              } else if (state.getAboutUsStatus.isSuccess) {
                return Padding(
                  padding: EdgeInsets.fromLTRB(16, 64, 16, context.padding.bottom + 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Hero(
                        tag: 'mainLogo',
                        child: SvgPicture.asset(AppIcons.splashLogo, width: context.sizeOf.width * .5),
                      ),
                      const SizedBox(height: 32),
                      BlocBuilder<AboutUsBloc, AboutUsState>(
                        builder: (context, state) {
                          String data = state.aboutUs.content.replaceAll("<p>", '');
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: context.colorScheme.primaryContainer,
                            ),
                            child: Html(
                              data: data,
                              style: {
                                "p": Style(
                                  padding: HtmlPaddings.zero,
                                  fontSize: FontSize(14),
                                  color: context.textTheme.titleLarge?.color,
                                  fontFamily: context.textTheme.titleLarge?.fontFamily,
                                  fontWeight: FontWeight.w400,
                                ),
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      WCustomTappableButton(
                        onTap: () {
                          if (Platform.isIOS) {
                            launchUrlString('https://apps.apple.com/ru/app/avto24/id6737540368',
                                mode: LaunchMode.externalApplication);
                          } else {
                            launchUrlString('https://play.google.com/store/apps/details?id=org.avto.avto24&hl=ru',
                                mode: LaunchMode.externalApplication);
                          }
                        },
                        borderRadius: BorderRadius.circular(12),
                        rippleColor: (Theme.of(context).textTheme.displayLarge?.color ?? AppColors.cyprus).withOpacity(.15),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: context.colorScheme.primaryContainer,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(AppIcons.star),
                              const SizedBox(width: 8),
                              Text(
                                context.localize(NavigatorLocaleKeys.rate_app),
                                style: context.textTheme.headlineSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                );
              } else if (state.getAboutUsStatus.isSuccess) {
                return const Column(
                  children: [
                    ErrorStateTextWidget(),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  _rateApp() async {
    final InAppReview inAppReview = InAppReview.instance;
    bool available = await inAppReview.isAvailable();
    if (available) {
      inAppReview.requestReview();
    }
  }
}
