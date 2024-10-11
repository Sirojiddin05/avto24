import 'package:flutter/material.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/util/activity_indicator.dart';
import 'package:i_watt_app/core/util/debouncer_pagination.dart';

class ReviewPaginator extends StatefulWidget {
  final VoidCallback fetchMoreFunction;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final bool hasMoreToFetch;
  final int length;
  final FormzSubmissionStatus fetchMoreListStatus;
  final ScrollController scrollController;

  const ReviewPaginator({
    super.key,
    required this.scrollController,
    required this.fetchMoreFunction,
    required this.itemBuilder,
    required this.hasMoreToFetch,
    required this.length,
    required this.fetchMoreListStatus,
  });

  @override
  State<ReviewPaginator> createState() => _ReviewPaginatorState();
}

class _ReviewPaginatorState extends State<ReviewPaginator> {
  final DeBouncer _debouncer = DeBouncer(milliseconds: 40);

  @override
  void initState() {
    widget.scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final maxScroll = widget.scrollController.position.maxScrollExtent;
    final currentScroll = widget.scrollController.offset;
    final bool isPagination = maxScroll - (MediaQuery.sizeOf(context).height * 2) < currentScroll;
    _debouncer.run(
      () {
        if (widget.fetchMoreListStatus != FormzSubmissionStatus.inProgress) {
          if (isPagination && widget.hasMoreToFetch) {
            debugPrint('------->>>>> isPagination Review');
            widget.fetchMoreFunction();
          }
        }
      },
    );
  }

  Widget reviewItemBuilder(int index, BuildContext context) {
    return widget.itemBuilder(context, index);
  }

  Widget get reviewSliverList => SliverList.separated(
      itemCount: widget.length + 1,
      itemBuilder: (context, index) {
        if (index > widget.length - 1) {
          if (widget.fetchMoreListStatus == FormzSubmissionStatus.inProgress) {
            return const ActivityIndicator();
          }
          return const SizedBox();
        }
        return reviewItemBuilder(index, context);
      },
      separatorBuilder: (context, index) => const SizedBox(height: 12));

  @override
  Widget build(BuildContext context) => reviewSliverList;
}
