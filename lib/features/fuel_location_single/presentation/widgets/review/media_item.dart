import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/util/enums/media_types_enum.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity%20copy.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/media_viewer.dart';
import 'package:video_player/video_player.dart';

class MediaItem extends StatefulWidget {
  const MediaItem({Key? key, required this.item, required this.index, required this.reviewBloc}) : super(key: key);

  final MediaEntityLocal item;
  final int index;
  final ReviewBloc reviewBloc;

  @override
  State<MediaItem> createState() => _MediaItemState();
}

class _MediaItemState extends State<MediaItem> {
  late VideoPlayerController _controller;
  late bool isInitialized = false;

  @override
  void initState() {
    if (widget.item.mediaType == MediaType.video) {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.item.mediaUrl))
        ..initialize().then((_) {
          isInitialized = true;
          setState(() {});
        });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: GestureDetector(
        onTap: () {
          showGeneralDialog(
            barrierDismissible: false,
            barrierColor: Colors.black.withOpacity(0.5),
            transitionDuration: const Duration(milliseconds: 200),
            context: context,
            pageBuilder: (context, anim1, anim2) {
              return MediaViewer(
                index: widget.index,
                reviewBloc: widget.reviewBloc,
              );
            },
            transitionBuilder: (context, anim1, anim2, child) {
              return SlideTransition(
                position: Tween(begin: const Offset(0, 1), end: const Offset(0, 0)).animate(anim1),
                child: child,
              );
            },
          );
        },
        child: Container(
          height: 72,
          width: 72,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              width: 1,
              color: AppColors.solitude2,
            ),
          ),
          child: Stack(
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: widget.item.isUrl
                      ? widget.item.mediaType == MediaType.image
                          ? Image.network(
                              widget.item.mediaUrl,
                              fit: BoxFit.cover,
                              width: 72,
                              height: 72,
                            )
                          : Image.memory(
                              widget.item.uint8list!,
                              fit: BoxFit.cover,
                              width: 72,
                              height: 72,
                            )
                      : Image.memory(
                          widget.item.uint8list!,
                          fit: BoxFit.cover,
                          width: 72,
                          height: 72,
                        )),
              Positioned(
                top: 4,
                right: 4,
                child: WScaleAnimation(
                  onTap: () {
                    context.read<ReviewBloc>().add(RemoveMedia(widget.item));
                  },
                  child: SvgPicture.asset(
                    AppConstants.icons.deleteMedia,
                    package: AppConstants.packageImage,
                  ),
                ),
              ),
              widget.item.mediaType == MediaType.video
                  ? Center(
                      child: WScaleAnimation(
                        onTap: () {
                          showGeneralDialog(
                            barrierDismissible: false,
                            barrierColor: Colors.black.withOpacity(0.5),
                            transitionDuration: const Duration(milliseconds: 400),
                            context: context,
                            pageBuilder: (context, anim1, anim2) {
                              return MediaViewer(
                                index: widget.index,
                                reviewBloc: widget.reviewBloc,
                              );
                            },
                            transitionBuilder: (context, anim1, anim2, child) {
                              return SlideTransition(
                                position: Tween(begin: const Offset(0, 1), end: const Offset(0, 0)).animate(anim1),
                                child: child,
                              );
                            },
                          );
                        },
                        child: SvgPicture.asset(
                          AppConstants.icons.play,
                          package: AppConstants.packageImage,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
