import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/internet_bloc/internet_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
// import 'package:lottie/lottie.dart';

class NoInternetBottomSheet extends StatelessWidget {
  const NoInternetBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InternetBloc, InternetState>(
      listener: (context, state) {
        if ((state.isConnected ?? false) && Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        return PopScope(
          canPop: state.isConnected ?? false,
          child: Container(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 16,
            ),
            decoration: BoxDecoration(
              color: context.theme.appBarTheme.backgroundColor,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                topLeft: Radius.circular(16),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 28),
                Image.asset(
                  AppConstants.images.noInternet,
                  package: AppConstants.packageImage,
                  width: 163,
                  height: 163,
                ),
                const SizedBox(height: 25),
                Text(
                  context.localize(NavigatorLocaleKeys.no_connection),
                  style: context.textTheme.displayLarge,
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    context.localize(NavigatorLocaleKeys.check_connection_and_update),
                    style: context.textTheme.labelMedium?.copyWith(color: AppColors.taxBreak),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),
                WButton(
                  isLoading: state.status.isInProgress,
                  margin: EdgeInsets.only(bottom: context.padding.bottom),
                  onTap: () => context.read<InternetBloc>().add(CheckConnectionEvent()),
                  text: context.localize(NavigatorLocaleKeys.refresh_the_page),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

void showNoInternetBottomSheet(BuildContext context) {
  showModalBottomSheet(
    isDismissible: false,
    context: context,
    enableDrag: false,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const NoInternetBottomSheet(),
  );
}
