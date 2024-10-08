import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';

typedef SplashItem = ({String icon, double scale, double left, double top});

class SplashScreen extends StatefulWidget {
  static Route route() => MaterialPageRoute<void>(
        builder: (_) => const SplashScreen(),
      );

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController logoController;
  late Animation<double> scaleAnimation;
  List<String> icons = [
    AppImages.splashItem1,
    AppImages.splashItem2,
    AppImages.splashItem3,
    AppImages.splashItem4,
    AppImages.splashItem5,
  ];
  List<SplashItem> pins = [];
  // List<double> scales = List.generate(8, (index) => .0);
  Timer? timer;

  Timer initTimer([double scale = 1]) {
    return Timer.periodic(const Duration(milliseconds: 300), (tick) {
      if (tick.tick > 8) {
        timer?.cancel();
        timer = initTimer(scale == 1 ? 0 : 1);
      }
      setState(() {
        pins.add((
          icon: AppImages.splashItem1,
          scale: [0.0, 1.0, 1.2][Random().nextInt(3) - 1],
          left: randomLeft(),
          top: randomTop(),
        ));
      });
    });
  }

  @override
  void initState() {
    super.initState();
    logoController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    scaleAnimation = Tween(begin: 1.0, end: 2.5).animate(CurvedAnimation(
      parent: logoController,
      curve: const Cubic(.5, .48, .36, 1.49),
    ));

    Future.delayed(const Duration(milliseconds: 400), () {
      timer = initTimer();
      logoController.forward();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeSwitcherBloc, ThemeSwitcherState>(
      builder: (context, themeState) {
        return AnnotatedRegion(
          value: SystemUiOverlayStyle.dark.copyWith(
            statusBarColor: Colors.transparent,
            statusBarBrightness: themeState.appTheme.isDark ? Brightness.dark : null,
            statusBarIconBrightness: themeState.appTheme.isDark ? Brightness.light : null,
            systemNavigationBarColor: context.theme.scaffoldBackgroundColor,
          ),
          child: Scaffold(
            body: Stack(
              children: [
                Positioned(
                  child: Image.asset(AppImages.splashBackground),
                ),
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: AnimatedBuilder(
                      animation: scaleAnimation,
                      builder: (context, child) {
                        return ScaleTransition(
                          scale: scaleAnimation,
                          child: Container(
                            height: context.sizeOf.width,
                            width: context.sizeOf.width,
                            decoration: ShapeDecoration(
                              shape: const OvalBorder(),
                              color: AppColors.dodgerBlue.withOpacity(.09),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: AnimatedBuilder(
                      animation: scaleAnimation,
                      builder: (context, child) {
                        return ScaleTransition(
                          scale: scaleAnimation,
                          child: Container(
                            height: context.sizeOf.width * .5,
                            width: context.sizeOf.width * .5,
                            decoration: ShapeDecoration(
                              shape: const OvalBorder(),
                              color: AppColors.dodgerBlue.withOpacity(.12),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                ...(pins.map(
                  (e) => Positioned(
                    left: e.left,
                    top: e.top,
                    child: SafeArea(
                      child: AnimatedScale(
                        duration: const Duration(milliseconds: 200),
                        curve: const Cubic(.5, .48, .36, 1.49),
                        scale: e.scale,
                        child: SvgPicture.asset(e.icon),
                      ),
                    ),
                  ),
                )),
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: context.sizeOf.width * .25,
                  right: context.sizeOf.width * .25,
                  child: SvgPicture.asset(AppImages.auto24Logo),
                ),
              ],
            ),
            // body: Column(
            //   crossAxisAlignment: CrossAxisAlignment.stretch,
            //   children: [
            //     const Spacer(),
            //     FadeTransition(
            //       opacity: logoController,
            //       child: Transform.scale(
            //         scale: 1.2,
            //         child: SvgPicture.asset(AppImages.auto24Logo),
            //       ),
            //     ),
            //     Expanded(
            //       child: Align(
            //         alignment: Alignment.bottomCenter,
            //         child: Transform.scale(
            //           scale: 2,
            //           child: Lottie.asset(AppJsons.splashLottie, height: 32, width: 20),
            //         ),
            //       ),
            //     ),
            //     SizedBox(height: context.padding.bottom + 20)
            //   ],
            // ),
          ),
        );
      },
    );
  }

  double randomLeft() {
    double n = 0.0;
    n = Random().nextDouble() * (context.sizeOf.width - 40);
    return n;
  }

  double randomTop([double? plus]) {
    double n = 0.0;
    n = Random().nextDouble() * ((context.sizeOf.height * .3) + (plus ?? 0));
    return n;
  }
}
