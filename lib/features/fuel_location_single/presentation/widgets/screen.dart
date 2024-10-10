import 'package:flutter/cupertino.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/review_screen.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/send_fuel_price_bottomsheet.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class FuelPriceSreen extends StatelessWidget {
  const FuelPriceSreen({super.key});

  @override
  Widget build(BuildContext context) => WButton(
        onTap: () {
          Navigator.of(context, rootNavigator: true).push(
            MaterialWithModalsPageRoute(
              builder: (ctx) => const ReviewScreen(),
            ),
          );
          // showCupertinoModalBottomSheet(
          //     backgroundColor: AppColors.white,
          //     topRadius: Radius.circular(12),
          //     context: context,
          //     builder: (_) => SendFuelPriceBottomSheet());
        },
        text: "open",
      );
}
