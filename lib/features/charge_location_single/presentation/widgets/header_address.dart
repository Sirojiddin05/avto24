import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class LocationSingleHeaderAddress extends SliverPersistentHeaderDelegate {
  final String locationAddress;
  final String distance;

  const LocationSingleHeaderAddress({required this.locationAddress, this.distance = ''});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        border: const Border(
          bottom: BorderSide(
            color: AppColors.solitude,
            width: 1,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  locationAddress,
                  maxLines: 2,
                  style: context.textTheme.titleMedium!.copyWith(
                    fontSize: 12,
                  ),
                ),
              ),
              if (distance.isNotEmpty && distance != '-1.0') ...{
                const SizedBox(width: 16),
                AssetBundleWrapper(child: SvgPicture.asset(AppIcons.runner)),
                const SizedBox(width: 4),
                Text(
                  distance,
                  style: context.textTheme.titleMedium!.copyWith(
                    fontSize: 12,
                  ),
                ),
              }
            ],
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 56;

  @override
  double get minExtent => 56;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => this != oldDelegate;
}
