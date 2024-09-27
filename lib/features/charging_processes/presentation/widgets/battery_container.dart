import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/features/charging_processes/presentation/widgets/dotted_row.dart';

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

  @override
  void initState() {
    super.initState();
    if (widget.percent == 0) {
      colorBackground = colorBackground1;
      colorForeground = colorForeground1;
    } else if (widget.percent <= 20) {
      colorBackground = colorBackground3;
      colorForeground = colorForeground3;
    } else if (widget.percent >= 20 && widget.percent < 50) {
      colorBackground = colorBackground3;
      colorForeground = colorForeground3;
    } else if (widget.percent > 50) {
      colorBackground = colorBackground2;
      colorForeground = colorForeground2;
    }
    initializeDottedRowPositions();
    startAnimation();
  }

  @override
  void didUpdateWidget(covariant BatteryContainer oldWidget) {
    if (widget.percent == 0) {
      colorBackground = colorBackground1;
      colorForeground = colorForeground1;
    } else if (widget.percent <= 20) {
      colorBackground = colorBackground3;
      colorForeground = colorForeground3;
    } else if (widget.percent >= 20 && widget.percent < 50) {
      colorBackground = colorBackground3;
      colorForeground = colorForeground3;
    } else if (widget.percent > 50) {
      colorBackground = colorBackground2;
      colorForeground = colorForeground2;
    }
    super.didUpdateWidget(oldWidget);
  }

  List<double> dottedRowPositions = [0.0, 0.0, 0.0, 0.0, 0.0];
  Timer? _timer;

  void initializeDottedRowPositions() {
    // Set initial positions for the DottedRows
    for (int i = 0; i < dottedRowPositions.length; i++) {
      dottedRowPositions[i] = i * 4.0; // Example: spacing of 4.0 between rows
    }
  }

  void startAnimation() {
    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      updateDottedRowPositions();
    });
  }

  void updateDottedRowPositions() {
    setState(() {
      // Update the positions dynamically based on the current percent
      for (int i = 0; i < dottedRowPositions.length; i++) {
        dottedRowPositions[i] += 2; // Adjust this value to control the animation speed
        if (dottedRowPositions[i] > 5.0) {
          dottedRowPositions[i] = 0.0; // Reset position for looping effect
        }
      }
    });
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
                    padding: const EdgeInsets.all(.7),
                    decoration: BoxDecoration(color: colorBackground),
                    child: Stack(
                      children: [
                        for (int i = 0; i < dottedRowPositions.length; i++)
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 200),
                            top: 2.0 + dottedRowPositions[i], // Position adjustment based on state
                            left: 3,
                            child: DottedRow(
                              colorForeground: colorForeground,
                              missedIndexes: getMissedIndexes(i), // Method to define missedIndexes based on index
                              dotCount: 18,
                            ),
                          ),
                        // DottedRow(
                        //   colorForeground: colorForeground,
                        //   missedIndexes: const [15, 11, 7, 4],
                        //   dotCount: 18,
                        // ),
                        // Padding(
                        //   padding: const EdgeInsets.symmetric(horizontal: 2),
                        //   child: DottedRow(
                        //     colorForeground: colorForeground,
                        //     missedIndexes: const [20, 16, 14, 12, 9, 6, 3],
                        //     dotCount: 17,
                        //   ),
                        // ),
                        // DottedRow(
                        //   colorForeground: colorForeground,
                        //   missedIndexes: const [13, 10, 5, 2],
                        //   dotCount: 18,
                        // ),
                        // Padding(
                        //   padding: const EdgeInsets.symmetric(horizontal: 2),
                        //   child: DottedRow(
                        //     colorForeground: colorForeground,
                        //     missedIndexes: const [12, 9, 6, 4],
                        //     dotCount: 17,
                        //   ),
                        // ),
                        // DottedRow(
                        //   colorForeground: colorForeground,
                        //   missedIndexes: const [14, 13, 7, 5],
                        //   dotCount: 18,
                        // ),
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

  List<int> getMissedIndexes(int index) {
    // Customize this logic to provide different missedIndexes based on the row index
    switch (index) {
      case 0:
        return const [15, 11, 7, 4];
      case 1:
        return const [20, 16, 14, 12, 9, 6, 3];
      case 2:
        return const [13, 10, 5, 2];
      case 3:
        return const [12, 9, 6, 4];
      case 4:
        return const [14, 13, 7, 5];
      default:
        return [];
    }
  }
}
