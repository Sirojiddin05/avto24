import 'dart:async';

import 'package:avto_24_navigator_package/features/common/presentation/widgets/tappable_area.dart';
import 'package:flutter/material.dart';
import 'package:flutter_touch_ripple/flutter_touch_ripple.dart';

class WCustomTappableButton extends StatefulWidget {
  final VoidCallback onTap;
  final BorderRadius borderRadius;
  final Color rippleColor;
  final Widget child;
  final Duration rippleDuration;
  const WCustomTappableButton(
      {super.key,
      required this.onTap,
      required this.borderRadius,
      required this.rippleColor,
      required this.child,
      this.rippleDuration = const Duration(milliseconds: 120)});

  @override
  State<WCustomTappableButton> createState() => _WCustomTappableButtonState();
}

class _WCustomTappableButtonState extends State<WCustomTappableButton> {
  bool isTappable = true;
  late Timer timer;

  @override
  Widget build(BuildContext context) {
    return TappableArea(
      borderRadius: widget.borderRadius,
      rippleColor: widget.rippleColor,
      onTap: () {
        if (isTappable) {
          isTappable = false;
          setState(() {});
          timer = Timer(widget.rippleDuration, () {
            if (timer.isActive) {
              timer.cancel();
            }
            setState(() {
              isTappable = true;
            });
            widget.onTap();
          });
        }
      },
      child: widget.child,
    );
  }
}
