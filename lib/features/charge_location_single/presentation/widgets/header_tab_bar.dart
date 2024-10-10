import 'package:flutter/material.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/custom_tab_indicator.dart';

class LocationSingleHeaderTabBar extends SliverPersistentHeaderDelegate {
  final TabController tabController;
  const LocationSingleHeaderTabBar({required this.tabController});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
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
        tabs: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text("About company", style: context.textTheme.bodyLarge),
          ),
          Row(
            children: [
              Text("Reviews", style: context.textTheme.bodyLarge),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                decoration: BoxDecoration(
                  color: AppColors.whiteSmoke,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  "325",
                  style: context.textTheme.titleMedium!.copyWith(
                    color: AppColors.lightSlateGrey,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 39;

  @override
  double get minExtent => 39;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => this != oldDelegate;
}
