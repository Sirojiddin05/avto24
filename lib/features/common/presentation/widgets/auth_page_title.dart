import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class AuthPageTitle extends StatelessWidget {
  final String title;
  const AuthPageTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textTheme.displayLarge?.copyWith(fontSize: 32),
      textAlign: TextAlign.left,
    );
  }
}
