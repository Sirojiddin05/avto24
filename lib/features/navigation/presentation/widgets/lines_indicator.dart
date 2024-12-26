import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class LinesIndicator extends StatelessWidget {
  final int length;
  final double offset;
  const LinesIndicator({super.key, required this.length, required this.offset});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (i) {
        bool isActive = ((offset - i).abs() <= 0.5);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 4,
          width: isActive ? 24 : 12,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color.lerp(
              AppColors.solitude,
              AppColors.blueBayoux.withOpacity(.5),
              isActive ? 1 : 0,
            ),
          ),
        );
      }),
    );
  }
}
