import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/phone_number_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class BlockedSheet extends StatelessWidget {
  const BlockedSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SheetWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SheetHeaderWidget(
            title: context.localize(NavigatorLocaleKeys.error),
            onClose: () => Navigator.of(context)
              ..pop()
              ..pop(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 32, 8),
            child: Text(
              // LocaleKeys.too_many_attempts.tr(),
              context.localize(NavigatorLocaleKeys.too_many_attempts),
              style: context.textTheme.headlineLarge,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              context.localize(NavigatorLocaleKeys.you_entered_wrong_code_three_times),
              style: context.textTheme.labelMedium?.copyWith(color: AppColors.taxBreak),
            ),
          ),
          BlocBuilder<AboutUsBloc, AboutUsState>(
            builder: (context, state) {
              return PhoneNumberContainer(phoneNumber: state.help.helpPhoneNumber);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(
              // LocaleKeys.support_service_number.tr(),
              context.localize(NavigatorLocaleKeys.support_service_number),
              style: context.textTheme.labelMedium?.copyWith(color: AppColors.taxBreak),
            ),
          ),
          SizedBox(height: context.padding.bottom + 16),
        ],
      ),
    );
  }
}
