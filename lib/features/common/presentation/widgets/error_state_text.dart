import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';

class ErrorStateTextWidget extends StatelessWidget {
  const ErrorStateTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          const Spacer(),
          Center(
            child: Text(context.localize(NavigatorLocaleKeys.failure_in_loading)),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
