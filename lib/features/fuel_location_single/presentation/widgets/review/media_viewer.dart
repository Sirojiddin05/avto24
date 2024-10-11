import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/w_appbar.dart';
import 'package:photo_view/photo_view.dart';

class MediaViewer extends StatefulWidget {
  const MediaViewer({
    Key? key,
    required this.index,
    required this.reviewBloc,
  }) : super(key: key);

  final int index;
  final ReviewBloc reviewBloc;

  @override
  State<MediaViewer> createState() => _MediaViewerState();
}

class _MediaViewerState extends State<MediaViewer> {
  late ValueNotifier<int> indexCarousel;

  @override
  void initState() {
    indexCarousel = ValueNotifier(widget.index);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.reviewBloc,
      child: Dismissible(
        key: const Key('#1'),
        direction: DismissDirection.vertical,
        onDismissed: (direction) => Navigator.pop(context),
        child: Scaffold(
          appBar: WAppBar(
            backgroundColor: Colors.transparent,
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
                    AppIcons.closeMediaReview,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: AppColors.mediaBack,
          extendBodyBehindAppBar: true,
          resizeToAvoidBottomInset: true,
          body: BlocBuilder<ReviewBloc, ReviewState>(
            builder: (context, state) {
              return Stack(
                children: [
                  PageView.builder(
                    itemCount: state.mediaEntities.length,
                    controller: PageController(initialPage: widget.index),
                    onPageChanged: (i) {
                      indexCarousel.value = i;
                    },
                    itemBuilder: (BuildContext context, int index) {
                      return state.mediaEntities[index].mediaType ==
                              MediaType.image
                          ? Padding(
                              padding: const EdgeInsets.all(16),
                              child: SizedBox(
                                height: MediaQuery.of(context).size.height * .7,
                                child: state.mediaEntities[index].isUrl
                                    ? PhotoView(
                                        imageProvider: NetworkImage(state
                                            .mediaEntities[index].mediaUrl),
                                        backgroundDecoration:
                                            const BoxDecoration(
                                                color: Colors.transparent),
                                        minScale:
                                            PhotoViewComputedScale.contained *
                                                .6,
                                        maxScale:
                                            PhotoViewComputedScale.covered * .8,
                                        initialScale:
                                            PhotoViewComputedScale.contained *
                                                1,
                                      )
                                    : PhotoView(
                                        imageProvider: FileImage(File(state
                                            .mediaEntities[index].mediaUrl)),
                                        backgroundDecoration:
                                            const BoxDecoration(
                                                color: Colors.transparent),
                                        minScale:
                                            PhotoViewComputedScale.contained *
                                                .6,
                                        maxScale:
                                            PhotoViewComputedScale.covered * .8,
                                        initialScale:
                                            PhotoViewComputedScale.contained *
                                                1,
                                      ),
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.all(16),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: Image.memory(
                                      state.mediaEntities[index].uint8list!,
                                      fit: BoxFit.contain,
                                      colorBlendMode: BlendMode.plus,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              .7,
                                    ),
                                  ),
                                  Container(
                                    color: AppColors.tangaroa.withOpacity(.2),
                                    height:
                                        MediaQuery.of(context).size.height * .7,
                                  ),
                                  WScaleAnimation(
                                    onTap: () {
                                      // Navigator.pushNamed(
                                      //   context,
                                      //   Routes.mediaPlayer,
                                      //   arguments: {
                                      //     'url': state
                                      //         .mediaEntities[index].mediaUrl,
                                      //   },
                                      // );
                                    },
                                    child: SvgPicture.asset(
                                      AppIcons.play,
                                      height: 36,
                                    ),
                                  ),
                                ],
                              ),
                            );
                    },
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 26,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      margin: const EdgeInsets.only(bottom: 60),
                      decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(.08),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: ValueListenableBuilder(
                        valueListenable: indexCarousel,
                        builder: (context, value, child) => Text(
                          "${value + 1}/${state.mediaEntities.length}",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(color: AppColors.secondaryText),
                        ),
                      ),
                    ),
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
