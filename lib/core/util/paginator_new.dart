import 'package:flutter/cupertino.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/util/activity_indicator.dart';
import 'package:i_watt_app/core/util/debouncer_pagination.dart';

class PaginatorNew extends StatefulWidget {
  final FormzSubmissionStatus paginatorStatus;
  final FormzSubmissionStatus fetchMoreListStatus;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final int itemCount;
  final VoidCallback fetchMoreFunction;
  final bool hasMoreToFetch;
  final Widget errorWidget;
  final EdgeInsets? padding;
  final Widget Function(BuildContext context, int index)? separatorBuilder;
  final Axis scrollDirection;
  final Widget? loadingWidget;
  final ScrollPhysics? physics;
  final Widget? emptyWidget;
  final Key? listViewKey;
  final bool shrinkWrap;
  final ScrollController? scrollController;

  const PaginatorNew({
    required this.paginatorStatus,
    required this.fetchMoreListStatus,
    required this.itemBuilder,
    required this.itemCount,
    required this.fetchMoreFunction,
    required this.hasMoreToFetch,
    required this.errorWidget,
    this.padding = EdgeInsets.zero,
    this.scrollDirection = Axis.vertical,
    this.separatorBuilder,
    this.loadingWidget,
    this.physics,
    this.emptyWidget,
    this.shrinkWrap = false,
    this.listViewKey,
    this.scrollController,
    Key? key,
  }) : super(key: key);

  @override
  State<PaginatorNew> createState() => _PaginatorNewState();
}

class _PaginatorNewState extends State<PaginatorNew> {
  late final ScrollController _scrollController;
  final DeBouncer _debouncer = DeBouncer(milliseconds: 80);

  @override
  void initState() {
    _scrollController = widget.scrollController ?? ScrollController();
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    final bool isPagination =
        maxScroll - (MediaQuery.sizeOf(context).height * 2) < currentScroll;
    _debouncer.run(() {
      if (!widget.fetchMoreListStatus.isInProgress) {
        if (isPagination && widget.hasMoreToFetch) {
          debugPrint('------->>>>> isPagination New');
          widget.fetchMoreFunction();
        }
      }
    });
  }

  /// --- Widgets ---

  Widget itemBuilderWidget(context, index) {
    return widget.itemBuilder(context, index);
  }

  Widget get itemList => ListView.separated(
      controller: _scrollController,
      scrollDirection: widget.scrollDirection,
      key: widget.listViewKey,
      physics: widget.physics ?? const AlwaysScrollableScrollPhysics(),
      padding: widget.padding,
      shrinkWrap: widget.shrinkWrap,
      itemBuilder: (context, index) {
        if (index > widget.itemCount - 1) {
          if (widget.hasMoreToFetch) {
            return const ActivityIndicator();
          }
          return const SizedBox();
        }
        return itemBuilderWidget(context, index);
      },
      separatorBuilder:
          widget.separatorBuilder ?? (context, index) => const SizedBox(),
      itemCount: widget.itemCount + 1);

  @override
  Widget build(BuildContext context) {
    if (widget.paginatorStatus == FormzSubmissionStatus.inProgress) {
      return widget.loadingWidget ??
          const Center(child: CupertinoActivityIndicator());
    } else if (widget.paginatorStatus == FormzSubmissionStatus.failure) {
      return widget.errorWidget;
    } else if (widget.paginatorStatus == FormzSubmissionStatus.success &&
        widget.itemCount != 0) {
      return itemList;
    } else if (widget.paginatorStatus == FormzSubmissionStatus.success &&
        widget.itemCount == 0) {
      return widget.emptyWidget ?? const SizedBox.shrink();
    } else {
      return const SizedBox.shrink();
    }
  }
}

class PaginatorNewWithoutController extends StatelessWidget {
  final FormzSubmissionStatus paginatorStatus;
  final FormzSubmissionStatus fetchMoreListStatus;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final int itemCount;
  final VoidCallback fetchMoreFunction;
  final bool hasMoreToFetch;
  final Widget errorWidget;
  final EdgeInsets? padding;
  final Widget Function(BuildContext context, int index)? separatorBuilder;
  final Axis scrollDirection;
  final Widget? loadingWidget;
  final ScrollPhysics? physics;
  final Widget? emptyWidget;

  final bool shrinkWrap;
  const PaginatorNewWithoutController({
    required this.paginatorStatus,
    required this.fetchMoreListStatus,
    required this.itemBuilder,
    required this.itemCount,
    required this.fetchMoreFunction,
    required this.hasMoreToFetch,
    required this.errorWidget,
    this.padding = EdgeInsets.zero,
    this.scrollDirection = Axis.vertical,
    this.separatorBuilder,
    this.loadingWidget,
    this.physics,
    this.emptyWidget,
    this.shrinkWrap = true,
    Key? key,
  }) : super(key: key);

  /// --- Widgets ---

  Widget itemBuilderWidget(context, index) {
    if (index == itemCount) {
      if (fetchMoreListStatus == FormzSubmissionStatus.inProgress) {
        return loadingWidget ??
            const Center(child: CupertinoActivityIndicator());
      }
      if (hasMoreToFetch) {
        fetchMoreFunction();
        return loadingWidget ??
            const Center(child: CupertinoActivityIndicator());
      }
      return const SizedBox();
    }
    return itemBuilder(context, index);
  }

  Widget get itemList => ListView.separated(
      scrollDirection: scrollDirection,
      physics: physics ?? const BouncingScrollPhysics(),
      padding: padding,
      shrinkWrap: shrinkWrap,
      itemBuilder: itemBuilderWidget,
      separatorBuilder:
          separatorBuilder ?? (context, index) => const SizedBox(),
      itemCount: itemCount + 1);

  @override
  Widget build(BuildContext context) {
    if (paginatorStatus == FormzSubmissionStatus.inProgress) {
      return loadingWidget ?? const Center(child: CupertinoActivityIndicator());
    } else if (paginatorStatus == FormzSubmissionStatus.failure) {
      return errorWidget;
    } else if (paginatorStatus == FormzSubmissionStatus.success &&
        itemCount != 0) {
      return itemList;
    } else if (paginatorStatus == FormzSubmissionStatus.success &&
        itemCount == 0) {
      return emptyWidget ?? const SizedBox.shrink();
    } else {
      return const SizedBox.shrink();
    }
  }
}
