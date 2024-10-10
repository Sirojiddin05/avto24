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
    _reviewBloc = ReviewBloc()..add(GetReviewListEvent());
    // addFunctionToRefreshObserver(context, getReviewList);
  }

  @override
  void dispose() {
    _reviewBloc.close();
    super.dispose();
  }

  /// --- Methods ---

  void getReviewList() => _reviewBloc.add(const GetReviewListEvent());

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
            title: 'Reviews'
            // context.read<LocaleBloc>().state.localeEntity.reviews,
            // extraActions: [
            //   BlocBuilder<ReviewBloc, ReviewState>(builder: (context, state) {
            //     if (state.reviewListStatus.isInitial) {
            //       _reviewBloc.add(EmitSortTypesEvent({
            //         0: context.read<LocaleBloc>().state.localeEntity.allTime,
            //         1: context.read<LocaleBloc>().state.localeEntity.perDay,
            //         2: context.read<LocaleBloc>().state.localeEntity.perWeek,
            //         3: context.read<LocaleBloc>().state.localeEntity.perMonth,
            //         4: context.read<LocaleBloc>().state.localeEntity.per3Months,
            //         5: context.read<LocaleBloc>().state.localeEntity.per6Months,
            //         6: context.read<LocaleBloc>().state.localeEntity.perYear,
            //       }));
            //     }
            //     if (state.isFiltered) {
            //       return WScaleAnimation(
            //         onTap: () {
            //           _reviewBloc.add(RemoveChangesEvent());
            //           _reviewBloc.add(const GetReviewListEvent());
            //         },
            //         eventName: 'Remove Changes Event',
            //         child: Text(
            //             context.read<LocaleBloc>().state.localeEntity.clear,
            //             style: Theme.of(context)
            //                 .textTheme
            //                 .bodyMedium!
            //                 .copyWith(color: AppColors.pink)),
            //       );
            //     }
            //     return const SizedBox();
            //   }),
            //   WScaleAnimation(
            //     vibrate: false,
            //     onTap: _openReviewFilterDialog,
            //     eventName: 'Open review filter dialog',
            //     child: Padding(
            //       padding:
            //           const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            //       child: SvgPicture.asset(AppIcons.filter,
            //           height: 24, fit: BoxFit.scaleDown),
            //     ),
            //   )
            // ],
            ),
        body: BlocConsumer<ReviewBloc, ReviewState>(
          listener: (_, state) {
            if (state.reviewListStatus.isFailure) {}
          },
          builder: (context, state) {
            if (state.reviewListStatus.isSuccess) {
              if (state.reviewsList.isNotEmpty) {
                return RefreshIndicator.adaptive(
                    onRefresh: () async {
                      // state.isFiltered
                      //     ? _reviewBloc.add(SetFilterEvent())
                      //     :
                      getReviewList();
                    },
                    child: paginatedReviewList(state));
              } else {
                return const EmptyPage(description: '');
              }
            } else if (state.reviewListStatus.isFailure) {
              return SliverErrorCaseWidget(
                onRefresh: () async {
                  _reviewBloc.add(GetReviewListEvent());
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
