import 'package:flutter/cupertino.dart';
import 'package:i_watt_app/core/config/app_colors.dart';

class ActivityIndicator extends StatelessWidget {
  final Color? color;
  final EdgeInsetsGeometry? padding;
  const ActivityIndicator({Key? key, this.color, this.padding})
      : super(key: key);

  Widget get primarySpinner => const CupertinoActivityIndicator();

  @override
  Widget build(BuildContext context) => CupertinoTheme(
      data: CupertinoTheme.of(context).copyWith(brightness: Brightness.light),
      child: Padding(
          padding: padding ?? EdgeInsets.all(0),
          child: Container(
              color: color ?? AppColors.transparent,
              child: Center(child: primarySpinner))));
}
