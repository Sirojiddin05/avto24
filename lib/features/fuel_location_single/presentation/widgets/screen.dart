import 'package:flutter/cupertino.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';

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
