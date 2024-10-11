import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/activity_indicator.dart';
import 'package:i_watt_app/core/util/paginator_new.dart';
import 'package:i_watt_app/core/util/sliver_error_case_widget.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/empty_page.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/review_card.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/w_appbar.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review_list_shimmer.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  late ReviewBloc _reviewBloc;

  @override
  void initState() {
    super.initState();
    _reviewBloc = ReviewBloc()
      ..add(GetReviewListEvent(
          companyId: "e2274a61-216f-4faa-9fdd-7e8f8dfd337c"));
    // addFunctionToRefreshObserver(context, getReviewList);
  }

  @override
  void dispose() {
    _reviewBloc.close();
    super.dispose();
  }

  /// --- Methods ---

  void getReviewList() => _reviewBloc.add(const GetReviewListEvent(
      companyId: "e2274a61-216f-4faa-9fdd-7e8f8dfd337c"));

  /// --- Widgets ---
  Widget reviewCard(ReviewEntity reviewEntity) => ReviewCard(
      key: ValueKey(reviewEntity.id),
      review: reviewEntity,
      whenEdited: (updated) {
        _reviewBloc.add(UpdateReviewLocallyEvent(updatedReview: updated));
      });

  Widget paginatedReviewList(ReviewState state) => PaginatorNew(
      itemCount: state.reviewsList.length,
      paginatorStatus: state.reviewListStatus,
      fetchMoreListStatus: state.reviewFetchMoreListStatus,
      padding: const EdgeInsets.all(16),
      loadingWidget: const ActivityIndicator(),
      hasMoreToFetch: state.reviewsFetchMore,
      itemBuilder: (_, i) => reviewCard(state.reviewsList[i]),
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      fetchMoreFunction: () => _reviewBloc.add(GetMoreReviewListEvent()),
      errorWidget: const Center(child: Icon(Icons.error)));

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _reviewBloc,
      child: Scaffold(
        appBar: WAppBar(
            hasUnderline: true,
            underlineColor: AppColors.lavender,
            title: 'Reviews'),
        body: BlocConsumer<ReviewBloc, ReviewState>(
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
                    child: paginatedReviewList(state));
              } else {
                return const EmptyPage(description: '');
              }
            } else if (state.reviewListStatus.isFailure) {
              return SliverErrorCaseWidget(
                onRefresh: () async {
                  _reviewBloc.add(GetReviewListEvent(
                      companyId: "e2274a61-216f-4faa-9fdd-7e8f8dfd337c"));
                },
              );
            } else {
              return const ReviewListShimmer();
            }
          },
        ),
      ),
    );
  }
}
