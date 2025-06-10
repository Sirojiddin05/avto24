import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_image.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/nav_bar.dart';

class NavBarItem extends StatelessWidget {
  final int currentIndex;
  final NavBar navBar;
  final String? avatar;
  final Widget? bottomText;

  const NavBarItem({
    this.avatar,
    required this.navBar,
    required this.currentIndex,
    this.bottomText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 5, bottom: context.padding.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (avatar != null)
            AnimatedContainer(
              duration: AppConstants.animationDuration,
              foregroundDecoration: BoxDecoration(
                shape: BoxShape.circle,
                border: (avatar?.isNotEmpty ?? false)
                    ? Border.all(
                        color: currentIndex == navBar.id ? AppColors.limeGreen : AppColors.white.withOpacity(0.1),
                      )
                    : null,
              ),
              child: WImage(
                imageUrl: avatar!,
                width: 24,
                height: 24,
                borderRadius: BorderRadius.circular(12),
                errorWidget: SvgPicture.asset(
                  currentIndex == navBar.id ? navBar.selectedIcon : navBar.unSelectedIcon,
                  package: navBar.package.isEmpty? null: navBar.package,
                  height: 24,
                  width: 24,
                ),
              ),
            )
          else
            SvgPicture.asset(
              currentIndex == navBar.id ? navBar.selectedIcon : navBar.unSelectedIcon,
              package: navBar.package.isEmpty? null: navBar.package,
              height: 24,
              width: 24,
            ),
          const Spacer(),
          if (bottomText != null)
            bottomText!
          else
            AnimatedDefaultTextStyle(
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: currentIndex == navBar.id
                  ? context.theme.bottomNavigationBarTheme.selectedLabelStyle!
                  : context.theme.bottomNavigationBarTheme.unselectedLabelStyle!,
              duration: AppConstants.animationDuration,
              child: Text(context.localize(navBar.title)),
            ),
        ],
      ),
    );
  }
}
