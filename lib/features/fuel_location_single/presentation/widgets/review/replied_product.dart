import 'package:flutter/cupertino.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_image.dart';

class RepliedProduct extends StatelessWidget {
  const RepliedProduct({
    super.key,
    required this.id,
    required this.image,
    required this.title,
    required this.company,
    required this.canNavigateToProductPage,
  });

  final String id;
  final String image;
  final String title;
  final String company;
  final bool canNavigateToProductPage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.solitude2,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          WImage(
            width: 56,
            height: 36,
            imageUrl: image,
            borderRadius: BorderRadius.circular(9),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.tangaroa,
                    letterSpacing: .1,
                    fontFamily: 'Roboto')),
          ),
        ],
      ),
    );
  }
}
