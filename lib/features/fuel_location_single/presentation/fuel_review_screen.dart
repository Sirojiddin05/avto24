import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/activity_indicator.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sliver_paginator.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_card.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review_list_shimmer.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class FuelReviewScreen extends StatefulWidget {
  const FuelReviewScreen({super.key});

  @override
  State<FuelReviewScreen> createState() => _FuelReviewScreenState();
}

class _FuelReviewScreenState extends State<FuelReviewScreen> {
  late ReviewBloc _reviewBloc;

  @override
  void initState() {
    super.initState();
    _reviewBloc = context.read<ReviewBloc>();
  }

  @override
  void dispose() {
    _reviewBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewBloc, ReviewState>(
      builder: (context, state) {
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

  Widget paginatedReviewList(ReviewState state) => SliverPaginator(
        itemCount: state.reviewsList.length,
        paginatorStatus: state.reviewListStatus,
        padding: const EdgeInsets.all(16),
        loadingWidget: const ActivityIndicator(),
        hasMoreToFetch: state.reviewsFetchMore,
        itemBuilder: (_, i) {
          return ReviewCard(
            review: state.reviewsList[i],
            margin: const EdgeInsets.symmetric(horizontal: 16)
                .copyWith(top: i == 0 ? 16 : null, bottom: i == (state.reviewsList.length - 1) ? context.padding.bottom + 50 + 12 : null),
            whenEdited: (updated) {
              _reviewBloc.add(UpdateReviewLocallyEvent(updatedReview: updated));
            },
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        fetchMoreFunction: () => _reviewBloc.add(GetMoreReviewListEvent()),
        errorWidget: const Center(child: Icon(Icons.error)),
      );
}
