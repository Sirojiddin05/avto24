import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/social_auth_enum.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:i_watt_app/features/map/presentation/widgets/animated_size_scale_map_widget.dart';

class SocialAuthWidget extends StatelessWidget {
  final VoidCallback onTap;
  final SocialAuthType socialAuthType;
  const SocialAuthWidget({super.key, required this.socialAuthType, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(),
      child: WCustomTappableButton(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        rippleColor: AppColors.white.withAlpha(30),
        child: Container(
          width: 228,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: socialAuthType.color,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                socialAuthType.icon,
              ),
              const SizedBox(width: 12),
              Text(
                'Войти через ${socialAuthType.title}',
                style: context.textTheme.bodyLarge?.copyWith(color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
