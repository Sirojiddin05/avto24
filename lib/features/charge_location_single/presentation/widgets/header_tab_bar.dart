import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/charge_location_single_entity.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/custom_tab_indicator.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class ChargerLocationSingleHeaderTabBar extends SliverPersistentHeaderDelegate {
  final ValueNotifier<int> tabIndex;
  final ValueChanged<int> onTab;
  final ChargeLocationSingleEntity chargerDetail;

  const ChargerLocationSingleHeaderTabBar({
    required this.tabIndex,
    required this.onTab,
    required this.chargerDetail,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return _HeaderTabBar(tabIndex: tabIndex, onTab: onTab, chargerDetail: chargerDetail);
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
  final ChargeLocationSingleEntity chargerDetail;

  const _HeaderTabBar({super.key, required this.tabIndex, required this.onTab, required this.chargerDetail});

  @override
  State<_HeaderTabBar> createState() => _HeaderTabBarState();
}

class _HeaderTabBarState extends State<_HeaderTabBar> with TickerProviderStateMixin {
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: widget.chargerDetail.sharhId.isEmpty ? 1 : 2, vsync: this)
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
        tabs: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ValueListenableBuilder(
                valueListenable: widget.tabIndex,
                builder: (context, index, child) {
                  return Text(
                    context.localize(NavigatorLocaleKeys.about_station),
                    style: context.textTheme.bodyLarge?.copyWith(color: index == 0 ? null : AppColors.eastBay),
                  );
                }),
          ),
          if (widget.chargerDetail.sharhId.isNotEmpty)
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
                // if (widget.fuelDetail.reviewCount != 0) ...[
                //   SvgPicture.asset(AppIcons.reviewStar),
                //   const SizedBox(width: 4),
                //   Text(
                //     widget.fuelDetail.rating,
                //     style: context.textTheme.titleMedium!.copyWith(
                //       color: AppColors.eastBay,
                //       fontSize: 11,
                //       fontWeight: FontWeight.w600,
                //     ),
                //   ),
                //   const SizedBox(width: 4),
                //   Container(
                //     padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                //     decoration: BoxDecoration(
                //       color: AppColors.whiteSmoke,
                //       borderRadius: BorderRadius.circular(4),
                //     ),
                //     child: Text(
                //       "(${widget.fuelDetail.reviewCount.toString()})",
                //       style: context.textTheme.titleMedium!.copyWith(
                //         color: AppColors.eastBay,
                //         fontSize: 10,
                //       ),
                //     ),
                //   ),
                // ]
              ],
            ),
        ],
      ),
    );
  }
}
