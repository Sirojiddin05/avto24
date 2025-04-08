import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/language_enum.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_features_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/custom_animation_builder.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/lines_indicator.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/lang_bottomsheet.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class VersionFeaturesSheet extends StatefulWidget {
  final bool hasLanguageSelector;
  final List<SliderDataEntity> list;

  const VersionFeaturesSheet({super.key, required this.list, this.hasLanguageSelector = false});

  @override
  State<VersionFeaturesSheet> createState() => _VersionFeaturesSheetState();
}

class _VersionFeaturesSheetState extends State<VersionFeaturesSheet> with SingleTickerProviderStateMixin {
  late final PageController pageController;
  late final ValueNotifier<int> currentPageIndex;

  @override
  void initState() {
    super.initState();
    pageController = PageController()
      ..addListener(() {
        setState(() {});
      });
    currentPageIndex = ValueNotifier<int>(0);
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: context.theme.appBarTheme.backgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * .63,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: context.theme.appBarTheme.backgroundColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  ),
                  child: NotificationListener(
                    onNotification: (OverscrollIndicatorNotification notification) {
                      notification.disallowIndicator();
                      return false;
                    },
                    child: PageView.custom(
                      controller: pageController,
                      physics: const ClampingScrollPhysics(),
                      onPageChanged: (page) => currentPageIndex.value = page,
                      childrenDelegate: SliverChildBuilderDelegate(
                        (context, index) => CustomBuilderAnimation(
                          index: index,
                          pageController: pageController,
                          feature: widget.list[index],
                        ),
                        childCount: widget.list.length,
                      ),
                      padEnds: true,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                LinesIndicator(
                  length: widget.list.length,
                  offset: pageController.hasClients ? pageController.page ?? 0 : 0,
                ),
                Row(
                  children: [
                    Expanded(
                      child: WButton(
                        onTap: () async {
                          if (currentPageIndex.value == 0 && widget.hasLanguageSelector) {
                            await showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (ctx) {
                                return BlocProvider.value(
                                  value: context.read<ProfileBloc>(),
                                  child: const LanguageBottomSheet(),
                                );
                              },
                            );
                          } else {
                            if (currentPageIndex.value != 0) {
                              pageController.previousPage(
                                duration: const Duration(milliseconds: 240),
                                curve: Curves.easeInOutQuad,
                              );
                            } else {
                              Navigator.pop(context);
                            }
                          }
                        },
                        color: AppColors.solitude,
                        borderRadius: 8,
                        margin: EdgeInsets.fromLTRB(16, 12, 5.5, context.padding.bottom + 10),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: currentPageIndex.value == 0 && widget.hasLanguageSelector
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      LanguageEnum.values
                                          .firstWhere((element) => element.locale.languageCode == context.locale.languageCode)
                                          .icon,
                                      width: 24,
                                      height: 24,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      LanguageEnum.values
                                          .firstWhere((element) => element.locale.languageCode == context.locale.languageCode)
                                          .title,
                                      style: context.theme.textTheme.bodySmall,
                                    ),
                                    const SizedBox(width: 4),
                                    SvgPicture.asset(
                                      AppIcons.chevronDown,
                                      colorFilter: const ColorFilter.mode(AppColors.cyprus, BlendMode.srcIn),
                                      height: 20,
                                      width: 20,
                                    ),
                                  ],
                                )
                              : Text(
                                  context.localize(NavigatorLocaleKeys.to_back),
                                  style: context.textTheme.bodySmall,
                                ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: WButton(
                        onTap: () {
                          if (currentPageIndex.value != (widget.list.length - 1)) {
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 240),
                              curve: Curves.easeInOutQuad,
                            );
                          } else {
                            Navigator.pop(context);
                          }
                        },
                        text: context.localize(NavigatorLocaleKeys.next),
                        borderRadius: 8,
                        margin: EdgeInsets.fromLTRB(5.5, 12, 16, context.padding.bottom + 10),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Positioned(
              top: 16,
              right: 16,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 28,
                  height: 28,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(.1),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: SvgPicture.asset(AppIcons.close),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
