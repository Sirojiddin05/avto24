import 'dart:async';
import 'dart:math';

import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/enums/instructions_type.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/connector_types_bloc/connector_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/facilities_bloc/facilities_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/internet_bloc/internet_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_statuses_bloc/location_statuses_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/power_types_bloc/power_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/blocs/instructions_bloc/instructions_bloc.dart';

class SplashItem {
  final String icon;
  final Color color;

  SplashItem({
    required this.color,
    required this.icon,
  });
}

class SplashScreen extends StatefulWidget {
  static Route route() => MaterialPageRoute<void>(
        builder: (_) => const SplashScreen(),
      );

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController circularProgressController;
  late final AnimationController scaleController;
  late final List<AnimationController> pointsScaleController;
  late final Animation<double> firstCircleScaleAnimation;
  late final Animation<double> secondCircleScaleAnimation;
  late final List<Animation<double>> _pointsScaleAnimation;
  final Random _random = Random();
  bool showCircles = false;

  final splashItems = <SplashItem>[
    SplashItem(color: AppColors.dodgerBlue, icon: AppIcons.petrolLocation),
    SplashItem(color: AppColors.limeGreen, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.internationOrange, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.twoUnions),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.union),
    SplashItem(color: AppColors.solitude1, icon: AppIcons.dieselLocation),
    SplashItem(color: AppColors.dodgerBlue, icon: AppIcons.petrolLocation),
    SplashItem(color: AppColors.limeGreen, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.internationOrange, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.twoUnions),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.union),
    SplashItem(color: AppColors.solitude1, icon: AppIcons.dieselLocation),
    SplashItem(color: AppColors.dodgerBlue, icon: AppIcons.petrolLocation),
    SplashItem(color: AppColors.limeGreen, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.internationOrange, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.twoUnions),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.union),
    SplashItem(color: AppColors.solitude1, icon: AppIcons.dieselLocation),
    SplashItem(color: AppColors.dodgerBlue, icon: AppIcons.petrolLocation),
    SplashItem(color: AppColors.limeGreen, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.internationOrange, icon: AppIcons.gasLocation),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.twoUnions),
    SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.union),
    SplashItem(color: AppColors.solitude1, icon: AppIcons.dieselLocation),
  ];

  @override
  void initState() {
    super.initState();
    scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    firstCircleScaleAnimation = Tween(begin: 1.0, end: 2.0).animate(
      CurvedAnimation(
        parent: scaleController,
        curve: const Cubic(.3, .1, 0, 2.5),
      ),
    );
    secondCircleScaleAnimation = Tween(begin: 1.0, end: 3.0).animate(
      CurvedAnimation(
        parent: scaleController,
        curve: const Cubic(.3, .1, 0, 2.5),
      ),
    );
    circularProgressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )
      ..forward()
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          scaleController.forward();
        }
      });

    pointsScaleController = List.generate(16, (index) {
      return AnimationController(
        duration: const Duration(seconds: 2),
        vsync: this,
      );
    });

    _pointsScaleAnimation = List.generate(16, (index) {
      return Tween<double>(
        begin: 0, // start scale
        end: 1.2, // end scale
      ).animate(CurvedAnimation(
        parent: pointsScaleController[index],
        curve: Curves.easeInOut,
      ));
    });

    scaleController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        showCircles = true;
        setState(() {});
        final timer = Timer.periodic(const Duration(milliseconds: 50), (ticks) {
          if (ticks.tick < 12) {
            final neededIndex = ticks.tick.isOdd ? ticks.tick : 12 - ticks.tick;
            pointsScaleController[neededIndex]
              ..forward()
              ..repeat(reverse: true);
          } else {
            ticks.cancel();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    scaleController.dispose();
    circularProgressController.dispose();
    for (final controller in pointsScaleController) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return BlocListener<InternetBloc, InternetState>(
      listenWhen: (state1, state2) => state1.isConnected != state2.isConnected,
      listener: (context, state) {
        final isConnected = state.isConnected;
        if (isConnected ?? false) {
          context.read<AuthenticationBloc>().add(SubscribeAuthenticationStream());
          context.read<FacilitiesBloc>().add(GetFacilitiesEvent());
          context.read<InstructionsBloc>().add(GetInstructionsEvent(InstructionsType.instruction.name));
          context.read<ConnectorTypesBloc>().add(GetConnectorTypesEvent());
          context.read<PowerTypesBloc>().add(GetPowerTypesEvent());
          context.read<LocationStatusesBloc>().add(GetLocationStatusesEvent());
          context.read<AboutUsBloc>().add(GetHelpEvent());
        }
      },
      child: BlocBuilder<ThemeSwitcherBloc, ThemeSwitcherState>(
        builder: (context, themeState) {
          return AnnotatedRegion(
            value: SystemUiOverlayStyle.dark.copyWith(
              statusBarColor: Colors.transparent,
              statusBarBrightness: themeState.appTheme.isDark ? Brightness.dark : null,
              statusBarIconBrightness: themeState.appTheme.isDark ? Brightness.light : null,
              systemNavigationBarColor: context.theme.scaffoldBackgroundColor,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Scaffold(
                  body: AssetBundleWrapper(child: Image.asset(AppImages.splashBackground)),
                ),
                Positioned(
                  left: -context.sizeOf.width * 0.32,
                  right: -context.sizeOf.width * 0.32,
                  child: ScaleTransition(
                    scale: secondCircleScaleAnimation,
                    child: Container(
                      width: context.sizeOf.width * 0.555,
                      height: context.sizeOf.width * 0.555,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 2,
                          color: AppColors.white.withOpacity(0.5),
                        ),
                        color: AppColors.dodgerBlue.withOpacity(0.09),
                      ),
                    ),
                  ),
                ),
                ScaleTransition(
                  scale: firstCircleScaleAnimation,
                  child: Container(
                    width: context.sizeOf.width * 0.555,
                    height: context.sizeOf.width * 0.555,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: 2,
                        color: AppColors.white.withOpacity(0.5),
                      ),
                      color: AppColors.dodgerBlue.withOpacity(0.12),
                    ),
                  ),
                ),
                if (showCircles) ...[
                  ...List.generate(6, (index) {
                    final halfWidth = screenSize.width;
                    final halfHeight = screenSize.height / 4;
                    final left = _random.nextDouble() * halfWidth;
                    final top = _random.nextDouble() * halfHeight;
                    return Positioned(
                      left: left,
                      top: context.padding.top + 8 + top,
                      child: AnimatedBuilder(
                        animation: pointsScaleController[index],
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _pointsScaleAnimation[index].value,
                            child: Container(
                              width: 50,
                              height: 50,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: splashItems[index].color,
                                border: Border.all(width: 5.64, color: AppColors.white),
                              ),
                              child: SvgPicture.asset(splashItems[index].icon),
                            ),
                          );
                        },
                      ),
                    );
                  }),
                  ...List.generate(6, (index) {
                    final width = screenSize.width;
                    final halfHeight = screenSize.height / 4;
                    final left = _random.nextDouble() * width;
                    final bottom = _random.nextDouble() * halfHeight;

                    return Positioned(
                      left: left,
                      bottom: context.padding.bottom + bottom + 8,
                      child: AnimatedBuilder(
                        animation: pointsScaleController[8 + index],
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _pointsScaleAnimation[8 + index].value,
                            child: Container(
                              width: 50,
                              height: 50,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: splashItems[index].color,
                                border: Border.all(width: 5.64, color: AppColors.white),
                              ),
                              child: SvgPicture.asset(splashItems[index].icon),
                            ),
                          );
                        },
                      ),
                    );
                  }),
                ],
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: context.sizeOf.width * 0.555,
                      height: context.sizeOf.width * 0.555,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: AnimatedBuilder(
                        animation: circularProgressController,
                        builder: (BuildContext context, Widget? child) {
                          return CircularProgressIndicator(
                            color: AppColors.dodgerBlue,
                            value: circularProgressController.value,
                            strokeWidth: 6,
                            strokeCap: StrokeCap.square,
                          );
                        },
                      ),
                    ),
                    SvgPicture.asset(
                      AppIcons.splashLogo,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
