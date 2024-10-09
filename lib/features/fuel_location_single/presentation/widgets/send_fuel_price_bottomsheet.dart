import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/default_text_field.dart';
import 'package:i_watt_app/features/common/presentation/widgets/info_container.dart';
import 'package:i_watt_app/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/fuel_price_card.dart';

class SendFuelPriceBottomSheet extends StatefulWidget {
  const SendFuelPriceBottomSheet({super.key});

  @override
  State<SendFuelPriceBottomSheet> createState() =>
      _SendFuelPriceBottomSheetState();
}

class _SendFuelPriceBottomSheetState extends State<SendFuelPriceBottomSheet> {
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.white,
        floatingActionButton: WButton(
            margin: EdgeInsets.symmetric(horizontal: 16),
            onTap: () {},
            text: "Yuborish"),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(AppIcons.closeBoldGrey, color: Colors.white),
                  Text("Yoqilg‘i narxini yuborish",
                      style: context.textTheme.displayMedium),
                  GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(AppIcons.closeBoldGrey))
                ],
              ),
              SizedBox(height: 16),
              Divider(
                  color: context.theme.dividerColor, height: 0, thickness: 1),
              InfoContainer(
                  infoText:
                      "Siz ushbu narxlarni yuborganligingiz haqida hech kimga aytmaymiz. Ma’lumotlaringiz sir saqlanadi.",
                  color: AppColors.geyser.withOpacity(0.32),
                  iconColor: AppColors.grey,
                  margin: EdgeInsets.fromLTRB(0, 16, 0, 28)),
              Expanded(
                child: ListView.separated(
                    physics: BouncingScrollPhysics(),
                    itemBuilder: (_, index) => FuelPriceCard(fuelMark: 'AI-80'),
                    separatorBuilder: (_, __) => SizedBox(height: 16),
                    itemCount: 5),
              ),
            ],
          ),
        ),
      );
}
