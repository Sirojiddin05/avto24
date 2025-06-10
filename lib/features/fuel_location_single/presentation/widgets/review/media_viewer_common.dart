import 'dart:io';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/util/enums/media_types_enum.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity%20copy.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/w_appbar.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class MediaViewerCommon extends StatefulWidget {
  final int index;

  final List<MediaEntity> mediaList;

  const MediaViewerCommon({
    super.key,
    required this.index,
    required this.mediaList,
  });

  @override
  State<MediaViewerCommon> createState() => _MediaViewerCommonState();
}

class _MediaViewerCommonState extends State<MediaViewerCommon> {
  late Set<MediaEntityLocal> localMediaList = {};
  bool mediaProcess = true;

  late ValueNotifier<int> indexCarousel;
  late PageController pageController;

  // PageController pageController = PageController(initialPage: widget.index);

  @override
  void initState() {
    super.initState();
    declareMediaType();
    indexCarousel = ValueNotifier(widget.index);
    pageController = PageController(initialPage: widget.index);
  }

  /// --- Methods ---  declareMediaType() async {

  // Function to determine the media type and process accordingly.
  void declareMediaType() async {
    if (widget.mediaList.isEmpty) {
      setState(() {
        mediaProcess = false;
      });
      return;
    }
    for (var media in widget.mediaList) {
      if (media.media.original.toLowerCase().contains(".mp4") ||
          media.media.original.toLowerCase().contains(".mov") ||
          media.media.original.toLowerCase().contains(".avi")) {
        final uint8list = await VideoThumbnail.thumbnailData(
            video: media.media.original, imageFormat: ImageFormat.WEBP, quality: 100);
        localMediaList.add(MediaEntityLocal(
          id: media.id,
          mediaUrl: media.media.original,
          mediaType: MediaType.video,
          uint8list: uint8list,
          isUrl: true,
        ));
      }
      if (media.media.original.toLowerCase().contains(".jpg") ||
          media.media.original.toLowerCase().contains(".jpeg") ||
          media.media.original.toLowerCase().contains(".svg") ||
          media.media.original.toLowerCase().contains(".png")) {
        localMediaList.add(
            MediaEntityLocal(id: media.id, mediaUrl: media.media.original, mediaType: MediaType.image, isUrl: true));
      }
      mediaProcess = false;
      setState(() {});
    }
  }

  void _opPageChanged(i) {
    if (i >= localMediaList.length) {
      indexCarousel.value = 1;
    } else {
      indexCarousel.value = i;
    }
  }

  /// --- Widgets ---

  Widget get gallery => Stack(children: [
        PhotoViewGallery.builder(
            scrollPhysics: const BouncingScrollPhysics(),
            onPageChanged: _opPageChanged,
            pageController: pageController,
            loadingBuilder: (context, event) =>
                const Center(child: CircularProgressIndicator.adaptive(backgroundColor: AppColors.white)),
            itemCount: localMediaList.length,
            builder: (context, index) {
              MediaEntityLocal localMedia = localMediaList.elementAt(index);
              ImageProvider<Object> imageProvider;
              if (localMedia.isUrl) {
                imageProvider = NetworkImage(localMedia.mediaUrl);
              } else {
                imageProvider = FileImage(File(localMedia.mediaUrl));
              }
              return localMedia.mediaType == MediaType.image
                  ? PhotoViewGalleryPageOptions(
                      imageProvider: imageProvider,
                      minScale: PhotoViewComputedScale.contained * .6,
                      maxScale: PhotoViewComputedScale.covered * .8,
                      initialScale: PhotoViewComputedScale.contained * 1)
                  : video(localMedia);
            }),
        Align(
            alignment: Alignment.bottomCenter,
            child: Container(
                height: 26,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                margin: const EdgeInsets.only(bottom: 60),
                decoration:
                    BoxDecoration(color: AppColors.white.withOpacity(.08), borderRadius: BorderRadius.circular(28)),
                child: ValueListenableBuilder(
                    valueListenable: indexCarousel,
                    builder: (context, value, child) {
                      return Text("${value + 1}/${localMediaList.length}",
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.secondaryText));
                    })))
      ]);

  PhotoViewGalleryPageOptions video(MediaEntityLocal localMedia) =>
      PhotoViewGalleryPageOptions.customChild(child: videoItem(localMedia));

  Widget videoItem(MediaEntityLocal localMedia) => mediaProcess
      ? const Center(child: CircularProgressIndicator.adaptive(backgroundColor: AppColors.white))
      : Padding(
          padding: const EdgeInsets.all(16),
          child: Stack(alignment: Alignment.center, children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.memory(localMedia.uint8list!,
                    fit: BoxFit.contain,
                    colorBlendMode: BlendMode.plus,
                    height: MediaQuery.of(context).size.height * .7)),
            Container(
              color: AppColors.tangaroa.withOpacity(.2),
              height: MediaQuery.of(context).size.height * .7,
            ),
            WScaleAnimation(
              onTap: () {
                // Navigator.pushNamed(
                //   context,
                //   Routes.mediaPlayer,
                //   arguments: {
                //     'url': localMedia.mediaUrl,
                //   },
                // );
              },
              child: SvgPicture.asset(
                package: AppConstants.packageImage,
                AppConstants.icons.play,
                height: 36,
              ),
            )
          ]));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: WAppBar(
          backgroundColor: AppColors.black,
          boxShadow: const [],
          hasBackButton: false,
          topMargin: 16,
          extraActions: [
            WScaleAnimation(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: SvgPicture.asset(
                  package: AppConstants.packageImage,
                  AppConstants.icons.closeMediaReview,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.black,
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: true,
        body: gallery);
  }
}
