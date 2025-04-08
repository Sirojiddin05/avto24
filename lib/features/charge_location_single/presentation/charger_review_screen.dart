import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/activity_indicator.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/charge_location_single_entity.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sliver_paginator.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_card.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review_list_shimmer.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class ChargerReviewScreen extends StatefulWidget {
  final Function(ScrollController, ScrollController) scrollControllerChanged;
  final ScrollController scrollController;
  final ChargeLocationSingleEntity chargerDetail;

  const ChargerReviewScreen({
    super.key,
    required this.scrollControllerChanged,
    required this.scrollController,
    required this.chargerDetail,
  });

  @override
  State<ChargerReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ChargerReviewScreen> {
  late final ScrollController _scrollController;
  late ReviewBloc _reviewBloc;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()
      ..addListener(() {
        if (mounted) {
          widget.scrollControllerChanged(_scrollController, widget.scrollController);
        }
      });
    _reviewBloc = context.read<ReviewBloc>();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _reviewBloc.close();
    super.dispose();
  }

  /// --- Methods ---

  void getReviewList() => _reviewBloc.add(GetReviewListEvent(companyId: widget.chargerDetail.sharhId));

  /// --- Widgets ---
  Widget reviewCard(ReviewEntity reviewEntity) => ReviewCard(
      key: ValueKey(reviewEntity.id),
      review: reviewEntity,
      whenEdited: (updated) {
        _reviewBloc.add(UpdateReviewLocallyEvent(updatedReview: updated));
      });

  // Widget reviewList(ReviewState state) => ReviewPaginator(
  //       scrollController: _scrollController,
  //       fetchMoreFunction: () => _reviewBloc.add(GetMoreReviewListEvent()),
  //       itemBuilder: (context, index) => reviewCard(state.reviewsList[index]),
  //       hasMoreToFetch: state.reviewsFetchMore,
  //       length: state.reviewsList.length,
  //       fetchMoreListStatus: state.reviewFetchMoreListStatus,
  //     );

  Widget paginatedReviewList(ReviewState state) => SliverPaginator(
        // scrollController: _scrollController,
        itemCount: state.reviewsList.length,
        paginatorStatus: state.reviewListStatus,
        // fetchMoreListStatus: state.reviewFetchMoreListStatus,
        padding: const EdgeInsets.all(16),
        loadingWidget: const ActivityIndicator(),
        hasMoreToFetch: state.reviewsFetchMore,
        itemBuilder: (_, i) {
          return ReviewCard(
            margin: const EdgeInsets.symmetric(horizontal: 16).copyWith(
                top: i == 0 ? 16 : null, bottom: i == (state.reviewsList.length - 1) ? context.padding.bottom + 50 + 12 : null),
            review: state.reviewsList[i],
            whenEdited: (updated) {
              _reviewBloc.add(UpdateReviewLocallyEvent(updatedReview: updated));
            },
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        fetchMoreFunction: () => _reviewBloc.add(GetMoreReviewListEvent()),
        errorWidget: const Center(child: Icon(Icons.error)),
      );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewBloc, ReviewState>(
      builder: (context, state) {
        if (widget.chargerDetail.sharhId.isEmpty) {
          return SliverToBoxAdapter(
            child: SizedBox(
              height: context.sizeOf.height * .6,
              child: const Center(
                child: EmptyStateWidget(
                  title: "title",
                  subtitle: "subtitle",
                  icon: AppImages.reviewEmpty,
                ),
              ),
            ),
          );
        }
        if (state.reviewListStatus.isSuccess) {
          if (state.reviewsList.isNotEmpty) {
            return paginatedReviewList(state);
          } else {
            return SliverToBoxAdapter(
              child: SizedBox(
                height: context.sizeOf.height * .6,
                child: Center(
                  child: EmptyStateWidget(
                    icon: AppImages.reviewEmpty,
                    title: context.localize(NavigatorLocaleKeys.there_is_no_comments),
                    subtitle: context.localize(NavigatorLocaleKeys.there_is_no_comments_for_this_place),
                  ),
                ),
              ),
            );
          }
        } else {
          return const SliverToBoxAdapter(child: ReviewListShimmer());
        }
      },
    );
  }
}
