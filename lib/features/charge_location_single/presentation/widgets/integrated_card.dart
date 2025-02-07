import 'dart:math';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gradient_animation_text/flutter_gradient_animation_text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class IntegratedCard extends StatelessWidget {
  const IntegratedCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LocationSingleCardWrapper(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14),
      margin: const EdgeInsets.all(16).copyWith(bottom: 0),
      child: Row(
        children: [
          SvgPicture.asset(AppImages.iWattSymbol),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GradientAnimationText(
                  duration: const Duration(seconds: 1),
                  transform: const GradientRotation(pi / 4),
                  colors: const [Color(0xff02191B), Color(0xff09C6D9)],
                  text: Text(
                    context.localize(NavigatorLocaleKeys.charging_via_iwatt),
                    style: context.textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.localize(NavigatorLocaleKeys.charging_via_iwatt_description),
                  style: context.textTheme.labelMedium?.copyWith(color: context.textTheme.titleLarge?.color),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
