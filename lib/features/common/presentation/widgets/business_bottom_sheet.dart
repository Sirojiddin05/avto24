import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/url_launch.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class BusinessBottomSheet extends StatelessWidget {
  final compaynId;

  const BusinessBottomSheet({super.key, this.compaynId});

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(20.0), topRight: Radius.circular(20.0)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 32),
              SvgPicture.asset(AppIcons.manage),
              const SizedBox(height: 42),
              Text(
                context.localize(NavigatorLocaleKeys.should_open_on_browser),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              Text(
                context.localize(NavigatorLocaleKeys.control_definition),
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      color: AppColors.tangaroa,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              WButton(
                onTap: () => UrlLauncher.getUrl(context.read<AboutUsBloc>().state.telegramLink),
                // UrlLauncher.getUrl("https://business.commeta.uz/sharh/form?source=avto24&company_id=$compaynId"),
                text: context.localize(NavigatorLocaleKeys.go),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      );
}
