import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/map_action_widgets.dart';

class QuickFilterWidget extends StatelessWidget {
  final String title;
  final String icon;
  final VoidCallback onTap;
  final String package;
  final ColorFilter? colorFilter;

  const QuickFilterWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    required this.package,
    this.colorFilter,
  });

  @override
  Widget build(BuildContext context) {
    return MapActionWidgets(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: WCustomTappableButton(
        onTap: onTap,
        rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              SvgPicture.asset(
                icon,
                package: package,
                colorFilter: colorFilter,
                height: colorFilter != null ? 18 : null,
                width: colorFilter != null ? 18 : null,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
