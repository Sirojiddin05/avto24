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

class SplashItem {
  final String icon;
  final double scale;
  final int left;
  final int top;

  SplashItem({
    required this.scale,
    required this.icon,
    required this.left,
    required this.top,
  });

  SplashItem copyWith({
    String? icon,
    double? scale,
    int? left,
    int? top,
  }) =>
      SplashItem(
        scale: scale ?? this.scale,
        icon: this.icon,
        left: left ?? this.left,
        top: top ?? this.top,
      );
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
  late final AnimationController logoController;
  late Animation<double> scaleAnimation;
  late final AnimationController pinsController;
  late Animation<double> pinsAnimation;
  final List<String> iconsList = [
    AppImages.splashItem1,
    AppImages.splashItem2,
    AppImages.splashItem3,
    AppImages.splashItem4,
    AppImages.splashItem5,
    AppImages.splashItem2,
    AppImages.splashItem4,
    AppImages.splashItem5,
    AppImages.splashItem1,
    AppImages.splashItem2,
    AppImages.splashItem3,
    AppImages.splashItem4,
    AppImages.splashItem5,
    AppImages.splashItem2,
    AppImages.splashItem4,
    AppImages.splashItem5,
  ];
  List<SplashItem> pins = [];
  List<({double left, double top})> pairs = [];
  // List<double> scales = List.generate(8, (index) => .0);
  Timer? timer;

  @override
  void initState() {
    super.initState();
    pinsController = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    logoController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    scaleAnimation = Tween(begin: 1.0, end: 2.5).animate(CurvedAnimation(
      parent: logoController,
      curve: const Cubic(.31, .29, 0, 1.37),
    ));
    logoController.forward();
    logoController.addListener(() {
      if (logoController.isCompleted) {
        pairs = [
          (left: 20, top: context.sizeOf.height * .15),
          (left: context.sizeOf.width * .5, top: context.sizeOf.height * .15),
          (left: 20, top: context.sizeOf.height * .3),
          (left: context.sizeOf.width * .5, top: context.sizeOf.height * .3),
          (left: 20, top: context.sizeOf.height * .65),
          (left: context.sizeOf.width * .5, top: context.sizeOf.height * .65),
          (left: 20, top: context.sizeOf.height * .8),
          (left: context.sizeOf.width * .5, top: context.sizeOf.height * .8),
        ];
        List<int> lefts = generateRandomDoubles(0, context.sizeOf.width, 16);
        List<int> tops = generateRandomDoubles(70, (context.sizeOf.height * .3), 8);
        List<int> tops2 = generateRandomDoubles(context.sizeOf.height * .6, (context.sizeOf.height * .8), 8);
        pins = List.generate(
          8,
          (index) {
            final randomLeft = randomPos(pairs[index].left, pairs[index].left + context.sizeOf.width * .5 - 20);
            final randomTop = randomPos(index < 2 ? 0 : pairs[index - (index.isOdd ? 2 : 1)].top, pairs[index].top);
            return SplashItem(
              icon: iconsList[index],
              scale: 0,
              left: randomLeft,
              top: randomTop,
              // left: lefts[index],
              // top: index < 8 ? tops[index] : tops2[index - 8],
            );
          },
        );

        pinsController.forward();
      }
    });
    pinsController.addListener(() {
      for (int i = 0; i < pins.length; i++) {
        pins[i] = pins[i].copyWith(scale: i.isEven ? pinsController.value : 1 - pinsController.value);
      }
    });
    pinsController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // List<int> lefts = generateRandomDoubles(0, context.sizeOf.width, 8);
        // List<int> tops = generateRandomDoubles(70, (context.sizeOf.height * .3), 4);
        // List<int> tops2 = generateRandomDoubles(context.sizeOf.height * .6, (context.sizeOf.height * .8), 4);

        int j = 0;
        for (int i = 0; i < pins.length; i++) {
          if (pins[i].scale == 0) {
            final randomLeft = randomPos(pairs[i].left, pairs[i].left + context.sizeOf.width * .5 - 20);
            final randomTop = randomPos(i < 2 ? 0 : pairs[i - (i.isOdd ? 2 : 1)].top, pairs[i].top);
            pins[i] = pins[i].copyWith(left: randomLeft, top: randomTop);
            j++;
          }
        }
        pinsController.reverse();
      }
      if (status == AnimationStatus.dismissed) {
        List<int> lefts = generateRandomDoubles(0, context.sizeOf.width, 8);
        List<int> tops = generateRandomDoubles(70, (context.sizeOf.height * .3), 8);
        List<int> tops2 = generateRandomDoubles(context.sizeOf.height * .6, (context.sizeOf.height * .8), 4);
        int j = 0;
        for (int i = 0; i < pins.length; i++) {
          if (pins[i].scale == 0) {
            final randomLeft = randomPos(pairs[i].left, pairs[i].left + context.sizeOf.width * .5 - 20);
            final randomTop = randomPos(i < 2 ? 0 : pairs[i - (i.isOdd ? 2 : 1)].top, pairs[i].top);
            pins[i] = pins[i].copyWith(left: randomLeft, top: randomTop);
            j++;
          }
        }
        pinsController.forward();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    logoController.dispose();
    pinsController.dispose();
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
                            height: context.sizeOf.width * .75,
                            width: context.sizeOf.width * .75,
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
                ...List.generate(pins.length, (i) {
                  return AnimatedBuilder(
                    animation: pinsController,
                    builder: (context, child) {
                      final e = pins[i];
                      return Positioned(
                        top: e.top.toDouble(),
                        left: e.left.toDouble(),
                        child: Transform.scale(
                          scale: e.scale,
                          child: SvgPicture.asset(e.icon),
                        ),
                      );
                    },
                  );
                }),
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

  List<int> generateRandomDoubles(double from, double to, int count) {
    final random = Random();
    List<int> randomInts = [];
    int intFrom = from.toInt();
    int intTo = to.toInt();
    for (int i = 0; i < count; i++) {
      int randomInt = intFrom + random.nextInt(intTo - intFrom + 1);
      randomInts.add(randomInt);
    }
    return randomInts;
  }

  int randomPos(double from, double to) {
    int intFrom = from.toInt();
    int intTo = to.toInt();
    int randomInt = intFrom + Random().nextInt(intTo - intFrom + 1);
    return randomInt;
  }
}
