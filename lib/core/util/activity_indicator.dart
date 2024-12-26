import 'package:flutter/cupertino.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class ActivityIndicator extends StatelessWidget {
  final Color? color;
  final EdgeInsetsGeometry? padding;

  const ActivityIndicator({super.key, this.color, this.padding});

  Widget get primarySpinner => const CupertinoActivityIndicator();

  @override
  Widget build(BuildContext context) => CupertinoTheme(
        data: CupertinoTheme.of(context).copyWith(brightness: Brightness.light),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(0),
          child: Container(
            color: color ?? AppColors.transparent,
            child: Center(child: primarySpinner),
          ),
        ),
      );
}
