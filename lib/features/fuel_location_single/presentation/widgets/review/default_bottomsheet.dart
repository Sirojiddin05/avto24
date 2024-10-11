import 'package:flutter/material.dart';
import 'package:i_watt_app/core/config/app_colors.dart';

class DefaultBottomSheet extends StatelessWidget {
  const DefaultBottomSheet({
    Key? key,
    this.height,
    required this.appBar,
    required this.body,
    this.bottom,
    this.borderRadius = 16,
    this.unfocusWhenOutSideTapped = true,
  }) : super(key: key);
  final double? height;
  final Widget appBar;
  final Widget body;
  final Widget? bottom;
  final double borderRadius;
  final bool unfocusWhenOutSideTapped;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (unfocusWhenOutSideTapped) {
          FocusScope.of(context).unfocus();
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(borderRadius),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 4,
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: AppColors.bottomsheetIndicator,
                  ),
                ),
                appBar,
                body,
              ],
            ),
          ),
          Container(
            color: AppColors.white,
            padding: bottom != null
                ? EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom + 16)
                : null,
            child: bottom != null ? bottom! : null,
          ),
        ],
      ),
    );
  }
}
