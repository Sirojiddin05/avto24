import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/util/enums/social_auth_enum.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_custom_tappable_button.dart';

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
        borderRadius: BorderRadius.circular(8),
        rippleColor: socialAuthType.color.withAlpha(50),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: socialAuthType.color.withOpacity(0.12),
          ),
          child: SvgPicture.asset(
            socialAuthType.icon,
            height: 24,
            width: 24,
          ),
        ),
      ),
    );
  }
}
