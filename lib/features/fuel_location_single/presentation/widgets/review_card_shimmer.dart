import 'package:flutter/material.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/features/common/presentation/widgets/shimmer_loader.dart';

class ReviewCardShimmer extends StatelessWidget {
  const ReviewCardShimmer({
    super.key,
    this.margin,
  });
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.fromLTRB(16, 6, 16, 12),
      width: double.maxFinite,
      height: 260,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.componentShadow,
      ),
      child: const ShimmerLoading(
        isLoading: true,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerContainer(
                  width: 40,
                  height: 40,
                  borderRadius: 20,
                  margin: EdgeInsets.only(right: 9),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerContainer(
                      width: 146,
                      height: 18,
                      borderRadius: 4,
                      margin: EdgeInsets.only(bottom: 6),
                    ),
                    Row(
                      children: [
                        ShimmerContainer(
                          width: 69,
                          height: 14,
                          borderRadius: 4,
                          margin: EdgeInsets.only(right: 4),
                        ),
                        ShimmerContainer(width: 29, height: 14, borderRadius: 4),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                ShimmerContainer(width: 28, height: 28, borderRadius: 4),
              ],
            ),
            ShimmerContainer(width: double.maxFinite, height: 1, borderRadius: 0),
            Row(
              children: [
                ShimmerContainer(
                  width: 69,
                  height: 16,
                  borderRadius: 4,
                  margin: EdgeInsets.only(right: 6),
                ),
                ShimmerContainer(width: 69, height: 16, borderRadius: 4),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerContainer(
                    width: double.maxFinite, height: 20, borderRadius: 4),
                ShimmerContainer(
                  width: double.maxFinite,
                  height: 20,
                  borderRadius: 4,
                  margin: EdgeInsets.symmetric(vertical: 6),
                ),
                ShimmerContainer(
                    width: double.maxFinite, height: 20, borderRadius: 4),
                ShimmerContainer(
                  width: 131,
                  height: 20,
                  borderRadius: 4,
                  margin: EdgeInsets.only(top: 6),
                ),
              ],
            ),
            Row(
              children: [
                ShimmerContainer(
                  width: 20,
                  height: 20,
                  borderRadius: 4,
                  margin: EdgeInsets.only(right: 4),
                ),
                ShimmerContainer(width: 77, height: 16, borderRadius: 4),
                Spacer(),
                ShimmerContainer(
                  width: 20,
                  height: 20,
                  borderRadius: 4,
                  margin: EdgeInsets.only(right: 4),
                ),
                ShimmerContainer(width: 77, height: 16, borderRadius: 4),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
