import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/charge_location_card_loader.dart';

class ChargeLocationCardsLoader extends StatelessWidget {
  const ChargeLocationCardsLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16.0),
      child: Shimmer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(10, (index) {
            return const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ChargeLocationCardLoader(),
                SizedBox(height: 16),
              ],
            );
          }),
        ),
      ),
    );
  }
}
