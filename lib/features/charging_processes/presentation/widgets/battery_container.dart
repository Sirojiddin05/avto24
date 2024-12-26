import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:particles_flutter/component/particle/particle.dart';
import 'package:particles_flutter/particles_engine.dart';

class BatteryContainer extends StatefulWidget {
  final int percent;

  const BatteryContainer({super.key, required this.percent});

  @override
  State<BatteryContainer> createState() => _BatteryContainerState();
}

class _BatteryContainerState extends State<BatteryContainer> {
  Color colorBackground = AppColors.taxBreak;
  Color colorForeground = AppColors.lightSlateGrey;
  final Color colorBackground1 = AppColors.taxBreak;
  final Color colorForeground1 = AppColors.lightSlateGrey;
  final Color colorBackground2 = AppColors.amazon;
  final Color colorForeground2 = AppColors.limeGreen;
  final Color colorBackground3 = AppColors.himalaya;
  final Color colorForeground3 = AppColors.brightSun2;
  List<Particle> particles = [];

  @override
  void initState() {
    super.initState();
    if (widget.percent == 0) {
      colorBackground = colorBackground1;
      colorForeground = colorForeground1;
    } else if (widget.percent <= 25) {
      colorBackground = colorBackground3;
      colorForeground = colorForeground3;
    } else {
      colorBackground = colorBackground2;
      colorForeground = colorForeground2;
    }
    particles = createParticles();
  }

  @override
  void didUpdateWidget(covariant BatteryContainer oldWidget) {
    if (widget.percent == 0) {
      colorBackground = colorBackground1;
      colorForeground = colorForeground1;
    } else if (widget.percent <= 25) {
      colorBackground = colorBackground3;
      colorForeground = colorForeground3;
    } else {
      colorBackground = colorBackground2;
      colorForeground = colorForeground2;
    }
    particles = createParticles();
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 71,
          height: 25,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.009)
                  ..rotateX(-.8),
                alignment: FractionalOffset.center,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 24,
                  width: 66,
                  decoration: BoxDecoration(color: colorBackground),
                  foregroundDecoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        colorBackground,
                        AppColors.white.withOpacity(.6),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 1.7,
                left: 3,
                child: Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.009)
                    ..rotateX(-.8),
                  alignment: FractionalOffset.center,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 22,
                    width: 65,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(color: colorBackground),
                  ),
                ),
              ),
              Positioned(
                top: 1.7,
                left: 3,
                child: Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.009)
                    ..rotateX(-.1),
                  alignment: FractionalOffset.center,
                  child: IgnorePointer(
                    ignoring: true,
                    child: Particles(
                      key: UniqueKey(),
                      particles: particles,
                      height: 22,
                      width: 65,
                      onTapAnimation: false,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 1.7,
                left: 3,
                child: Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.009)
                    ..rotateX(-.8),
                  alignment: FractionalOffset.center,
                  child: Container(
                    width: 65,
                    height: 22,
                    alignment: Alignment.centerLeft,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 22,
                      width: 65 * (widget.percent / 100),
                      decoration: BoxDecoration(color: colorForeground),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: .3,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 3.14,
                  width: 72,
                  decoration: BoxDecoration(color: colorBackground),
                  foregroundDecoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        colorBackground,
                        AppColors.white.withOpacity(.2),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: .8,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 2,
                  width: 70,
                  decoration: BoxDecoration(color: colorBackground),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Particle> createParticles() {
    particles.clear();
    var rng = Random();
    List<Particle> bubbles = [];
    for (int i = 0; i < 100; i++) {
      bubbles.add(
        Particle(
          color: colorForeground.withOpacity(rng.nextDouble() * .8),
          size: 0.7,
          velocity: Offset(rng.nextDouble() * 20, rng.nextDouble() * randomSign() * 20),
        ),
      );
    }
    return bubbles;
  }

  double randomSign() {
    var rng = Random();
    return rng.nextBool() ? 1 : -1;
  }
}
