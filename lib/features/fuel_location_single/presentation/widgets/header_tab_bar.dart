import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/custom_tab_indicator.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class FuelLocationSingleHeaderTabBar extends SliverPersistentHeaderDelegate {
  final TabController tabController;
  final FuelLocationSingleEntity fuelDetail;
  const FuelLocationSingleHeaderTabBar({
    required this.tabController,
    required this.fuelDetail,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return _HeaderTabBar(tabController: tabController, fuelDetail: fuelDetail);
  }

  @override
  double get maxExtent => 39;

  @override
  double get minExtent => 39;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      this != oldDelegate;
}

class _HeaderTabBar extends StatefulWidget {
  final TabController tabController;
  final FuelLocationSingleEntity fuelDetail;
  const _HeaderTabBar(
      {super.key, required this.tabController, required this.fuelDetail});

  @override
  State<_HeaderTabBar> createState() => _HeaderTabBarState();
}

class _HeaderTabBarState extends State<_HeaderTabBar> {
  @override
  void initState() {
    super.initState();
    widget.tabController.addListener(() {
      setState(() {});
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
        controller: widget.tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorSize: TabBarIndicatorSize.label,
        indicatorWeight: 2,
        indicatorColor: AppColors.dodgerBlue,
        splashBorderRadius: BorderRadius.circular(8),
        indicator: CustomTabIndicator(),
        tabs: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              LocaleKeys.about_station.tr(),
              style: context.textTheme.bodyLarge?.copyWith(
                  color: widget.tabController.index == 0
                      ? null
                      : AppColors.eastBay),
            ),
          ),
          Row(
            children: [
              Text(LocaleKeys.review.tr(),
                  style: context.textTheme.bodyLarge?.copyWith(
                      color: widget.tabController.index == 1
                          ? null
                          : AppColors.eastBay)),
              const SizedBox(width: 4),
              if (widget.fuelDetail.reviewCount != 0) ...[
                SvgPicture.asset(AppIcons.reviewStar),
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
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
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
        ],
      ),
    );
  }
}
