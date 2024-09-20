import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/map/presentation/widgets/animated_size_scale_map_widget.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:i_watt_app/features/profile/presentation/widgets/pay_with_card_sheet.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class TopUpBalanceMessage extends StatelessWidget {
  const TopUpBalanceMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (o, n) {
        final balanceChanged = o.user.balance != n.user.balance;
        final currencyChanged = o.user.currency != n.user.currency;
        return balanceChanged || currencyChanged;
      },
      builder: (context, message) {
        return AnimatedScaleSizeWidget(
          buttonText: LocaleKeys.pay.tr(),
          onButtonTap: () {
            showPayWithCardSheet(context);
          },
          iconPath: AppImages.balanceMessage,
          body: RichText(
            text: TextSpan(
              text: LocaleKeys.you_owe.tr(),
              style: context.textTheme.titleLarge!.copyWith(color: AppColors.cyprus),
              children: [
                TextSpan(
                  text: '\n${message.user.balance} ${StorageRepository.getString(StorageKeys.currentCurrency)}',
                  style: context.textTheme.displaySmall!.copyWith(color: AppColors.amaranth, fontSize: 13),
                ),
                // if (context.locale.languageCode == 'uz') ...{
                //   //TODO
                //   TextSpan(
                //     text: 'miqdorda qarzdorlik mavjud',
                //     style: context.textTheme.headlineSmall!.copyWith(color: cyprus, fontSize: 12),
                //   ),
                // }
              ],
            ),
            maxLines: 2,
          ),
          isVisible: message.user.balance.contains('-'),
          width: context.sizeOf.width - 32,
        );
      },
    );
  }
}
