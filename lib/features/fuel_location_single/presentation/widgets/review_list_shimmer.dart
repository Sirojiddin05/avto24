import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review_card_shimmer.dart';

class ReviewListShimmer extends StatelessWidget {
  const ReviewListShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 3,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return const ReviewCardShimmer();
        },
      ),
    );
  }
}
