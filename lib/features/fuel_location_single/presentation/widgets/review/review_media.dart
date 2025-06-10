import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/media_viewer_common.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReviewMedia extends StatefulWidget {
  final ReviewEntity review;

  const ReviewMedia({
    super.key,
    required this.review,
  });

  @override
  State<ReviewMedia> createState() => _ReviewMediaState();
}

class _ReviewMediaState extends State<ReviewMedia> {
  @override
  void initState() {
    super.initState();
  }

  /// --- Methods ---
  void onTapMediaItem(int index) {
    Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(builder: (BuildContext context) {
      return MediaViewerCommon(index: index, mediaList: widget.review.media);
    }));
  }

  /// --- Widgets ---

  Widget videoItem(MediaEntity media) => Stack(children: [
        ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: CachedNetworkImage(
                width: 72,
                height: 72,
                memCacheWidth: 100,
                fit: BoxFit.cover,
                imageUrl: media.media.thumbnail?.s100x100 ?? "")),
        Container(color: AppColors.tangaroa.withOpacity(.2)),
        Center(
            child: SvgPicture.asset(
          AppConstants.icons.play,
          package: AppConstants.packageImage,
        ))
      ]);

  Widget imageItem(MediaEntity media) => ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: CachedNetworkImage(
          width: 72, height: 72, memCacheWidth: 100, fit: BoxFit.cover, imageUrl: media.media.s100x100));

  Widget imageOrVideoThumbItem(int index, MediaEntity media) => GestureDetector(
        onTap: () {
          onTapMediaItem(index);
        },
        child: Container(
          height: 72,
          width: 72,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
          ),
          child: media.media.thumbnail != null ? videoItem(media) : imageItem(media),
        ),
      );

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 4,
        runSpacing: 4,
        children: List.generate(
          widget.review.media.length,
          (index) => imageOrVideoThumbItem(
            index,
            widget.review.media[index],
          ),
        ),
      );
}
