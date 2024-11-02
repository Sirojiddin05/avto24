import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/util/activity_indicator.dart';
import 'package:i_watt_app/core/util/paginator_new.dart';
import 'package:i_watt_app/core/util/sliver_error_case_widget.dart';
import 'package:i_watt_app/features/charge_location_single/domain/entities/charge_location_single_entity.dart';
import 'package:i_watt_app/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/review_card.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review_card_shimmer.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review_list_shimmer.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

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
    _reviewBloc = ReviewBloc()..add(GetReviewListEvent(companyId: widget.chargerDetail.sharhId));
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

  Widget paginatedReviewList(ReviewState state) => PaginatorNew(
        scrollController: _scrollController,
        itemCount: state.reviewsList.length,
        paginatorStatus: state.reviewListStatus,
        fetchMoreListStatus: state.reviewFetchMoreListStatus,
        padding: const EdgeInsets.all(16),
        loadingWidget: const ActivityIndicator(),
        hasMoreToFetch: state.reviewsFetchMore,
        itemBuilder: (_, i) {
          return ReviewCard(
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
    return BlocProvider.value(
      value: _reviewBloc,
      child: BlocConsumer<ReviewBloc, ReviewState>(
        listener: (_, state) {
          if (state.reviewListStatus.isFailure) {}
        },
        builder: (context, state) {
          if (state.reviewListStatus.isSuccess) {
            if (state.reviewsList.isNotEmpty) {
              return RefreshIndicator.adaptive(
                onRefresh: () async {
                  getReviewList();
                },
                child: paginatedReviewList(state),
              );
            } else {
              return Center(
                  child: EmptyStateWidget(
                icon: AppImages.reviewEmpty,
                title: LocaleKeys.there_is_no_comments.tr(),
                subtitle: LocaleKeys.there_is_no_comments_for_this_place.tr(),
              ));
            }
          } else if (state.reviewListStatus.isFailure) {
            return SliverErrorCaseWidget(
              onRefresh: () async {
                _reviewBloc.add(GetReviewListEvent(companyId: widget.chargerDetail.sharhId));
              },
            );
          } else {
            return const ReviewListShimmer();
          }
        },
      ),
    );
  }
}
