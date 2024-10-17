import 'package:flutter/cupertino.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';

class FuelPriceSreen extends StatelessWidget {
  const FuelPriceSreen({super.key});

  @override
  Widget build(BuildContext context) => WButton(
        onTap: () {
          // Navigator.of(context, rootNavigator: true).push(
          //   MaterialWithModalsPageRoute(
          //     builder: (ctx) => const ReviewScreen(),
          //   ),
          // );
          // showCupertinoModalBottomSheet(
          //     backgroundColor: AppColors.white,
          //     topRadius: Radius.circular(12),
          //     context: context,
          //     builder: (_) => SendFuelPriceBottomSheet());
        },
        text: "open",
      );
}



