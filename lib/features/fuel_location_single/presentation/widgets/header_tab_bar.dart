import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/custom_tab_indicator.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelLocationSingleHeaderTabBar extends SliverPersistentHeaderDelegate {
  final ValueNotifier<int> tabIndex;
  final ValueChanged<int> onTab;
  final FuelLocationSingleEntity fuelDetail;

  const FuelLocationSingleHeaderTabBar({
    required this.tabIndex,
    required this.onTab,
    required this.fuelDetail,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return _HeaderTabBar(tabIndex: tabIndex, fuelDetail: fuelDetail, onTab: onTab);
  }

  @override
  double get maxExtent => 39;

  @override
  double get minExtent => 39;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => this != oldDelegate;
}

class _HeaderTabBar extends StatefulWidget {
  final ValueChanged<int> onTab;
  final ValueNotifier<int> tabIndex;
  final FuelLocationSingleEntity fuelDetail;

  const _HeaderTabBar({required this.tabIndex, required this.fuelDetail, required this.onTab});

  @override
  State<_HeaderTabBar> createState() => _HeaderTabBarState();
}

class _HeaderTabBarState extends State<_HeaderTabBar> with TickerProviderStateMixin {
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this)
      ..addListener(() {
        widget.onTab(tabController.index);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 39,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.cyprus.withOpacity(.14),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: TabBar(
        controller: tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorSize: TabBarIndicatorSize.label,
        indicatorWeight: 2,
        indicatorColor: AppColors.dodgerBlue,
        splashBorderRadius: BorderRadius.circular(8),
        indicator: CustomTabIndicator(),
        labelStyle: context.textTheme.bodyLarge,
        unselectedLabelStyle: context.textTheme.bodyLarge,
        labelColor: AppColors.cyprus,
        unselectedLabelColor: AppColors.eastBay,
        tabs: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              context.localize(NavigatorLocaleKeys.about_station),
            ),
          ),
          Row(
            children: [
              ValueListenableBuilder(
                valueListenable: widget.tabIndex,
                builder: (context, index, child) {
                  return Text(
                    context.localize(NavigatorLocaleKeys.review),
                    style: context.textTheme.bodyLarge?.copyWith(color: index == 1 ? null : AppColors.eastBay),
                  );
                },
              ),
              const SizedBox(width: 4),
              if (widget.fuelDetail.reviewCount > 0) ...[
                SvgPicture.asset(
                  PackageIcons.reviewStar,
                  package: AppConstants.packageImage,
                ),
                const SizedBox(width: 4),
                Text(
                  widget.fuelDetail.rating,
                  style: context.textTheme.titleMedium!.copyWith(
                    color: AppColors.eastBay,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                  decoration: BoxDecoration(
                    color: AppColors.whiteSmoke,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    "(${widget.fuelDetail.reviewCount.toString()})",
                    style: context.textTheme.titleMedium!.copyWith(
                      color: AppColors.eastBay,
                      fontSize: 10,
                    ),
                  ),
                ),
              ]
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              context.localize(NavigatorLocaleKeys.fuel_location_status),
            ),
          ),
        ],
      ),
    );
  }
}
