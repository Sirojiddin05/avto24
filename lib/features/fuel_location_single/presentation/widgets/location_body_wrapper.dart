import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class FuelLocationSingleBodyWrapper extends StatelessWidget {
  final Widget child;
  const FuelLocationSingleBodyWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.sizeOf.height,
      margin: const EdgeInsets.only(top: 20),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: child,
    );
  }
}
