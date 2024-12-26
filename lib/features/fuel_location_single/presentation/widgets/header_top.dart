import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';

class FuelLocationSingleHeaderTop extends SliverPersistentHeaderDelegate {
  final String locationName;
  final bool isLoading;

  const FuelLocationSingleHeaderTop({
    required this.locationName,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Shimmer(
      child: Container(
        height: 70,
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
        color: context.colorScheme.primaryContainer,
        child: ShimmerLoading(
          isLoading: isLoading,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: isLoading
                    ? ShimmerContainer(
                        height: 20,
                        width: context.sizeOf.width * .4,
                        borderRadius: 4,
                      )
                    : Text(
                        locationName,
                        style: context.textTheme.displayMedium,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
              ),
              const SizedBox(width: 12),
              WScaleAnimation(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset(
                  AppIcons.clearRounded,
                  height: 28,
                  width: 28,
                  // color: AppColors.dodgerBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  double get maxExtent => 70;

  @override
  double get minExtent => 70;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => this != oldDelegate;
}
