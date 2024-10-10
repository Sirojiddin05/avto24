import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';

class EmptyPage extends StatelessWidget {
  final EdgeInsets? padding;
  final String? icon;
  final bool hasTitle;
  final String? title;
  final String? description;
  final Color? bgColor;
  final Widget? nextChild;
  final Future<void> Function()? onRefresh;

  final Key? scrollKey;
  final ScrollController? scrollController;
  const EmptyPage({
    Key? key,
    this.padding,
    this.icon,
    this.hasTitle = true,
    this.title,
    this.description,
    this.bgColor,
    this.nextChild,
    this.onRefresh,
    this.scrollKey,
    this.scrollController,
  }) : super(key: key);

  Widget view(BuildContext context) => CustomScrollView(
          controller: scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          key: scrollKey,
          slivers: [
            SliverFillRemaining(
                child: Padding(
                    padding:
                        padding ?? const EdgeInsets.symmetric(horizontal: 36),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(icon ?? AppIcons.emptyResult),
                          if (hasTitle) ...{
                            Text(
                              title ?? "no result",
                              // context
                              //     .watch<LocaleBloc>()
                              //     .state
                              //     .localeEntity
                              //     .noSearchResult,
                              style: context.textTheme.titleLarge!.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                          },
                          Text(
                            description ?? "no result",
                            // context
                            //     .watch<LocaleBloc>()
                            //     .state
                            //     .localeEntity
                            //     .noSearchResultDesc,
                            style: context.textTheme.bodyMedium!.copyWith(
                              color: AppColors.secondaryText,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          nextChild ?? const SizedBox.shrink()
                        ])))
          ]);
  Widget viewWithRefresh(BuildContext context) => RefreshIndicator.adaptive(
      onRefresh: onRefresh ?? () async {}, child: view(context));
  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.maxFinite,
        color: bgColor,
        child: onRefresh != null ? viewWithRefresh(context) : view(context));
  }
}
