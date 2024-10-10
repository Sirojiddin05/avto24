import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_scale_animation.dart';

class MoreLessText extends StatefulWidget {
  final String comment;
  final int checkLength;
  final TextStyle? textStyle;
  final bool isToggled;
  final bool ismoreText;
  const MoreLessText(
      {Key? key,
      required this.comment,
      this.checkLength = 250,
      this.textStyle,
      this.isToggled = false,
      this.ismoreText = false})
      : super(key: key);

  @override
  State<MoreLessText> createState() => _MoreLessTextState();
}

class _MoreLessTextState extends State<MoreLessText> {
  late ExpandableController controller;
  late String truncatedComment;

  @override
  void initState() {
    super.initState();
    controller = ExpandableController();
    checkAndToggleText();
  }

  /// --- Methods ---

  void checkAndToggleText() {
    if (widget.isToggled) {
      controller.toggle();
    }
  }

  /// --- Widgets ---
  @override
  Widget build(BuildContext context) {
    truncatedComment = widget.comment.substring(
        0,
        widget.comment.length > widget.checkLength
            ? widget.checkLength
            : widget.comment.length);
    final moreText = 'more';
    // final lessText = context.watch<LocaleBloc>().state.localeEntity.less;

    return ExpandablePanel(
      controller: controller,
      collapsed: Text.rich(TextSpan(
          text: truncatedComment,
          style: widget.textStyle ??
              context.textTheme.bodyMedium!.copyWith(
                  color: AppColors.tangaroa,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  letterSpacing: .25,
                  fontFamily: 'Roboto'),
          children: [
            if (widget.comment.length > widget.checkLength) ...{
              const WidgetSpan(child: SizedBox(width: 2)),
              WidgetSpan(
                  child: WScaleAnimation(
                      onTap: () => widget.ismoreText == false
                          ? controller.toggle()
                          : null,
                      child: Transform.translate(
                          offset: const Offset(0, 1),
                          child: Text("...$moreText",
                              style: context.textTheme.bodyMedium!.copyWith(
                                  color: AppColors.dodgerBlue1,
                                  fontSize: 14,
                                  letterSpacing: .25,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'Roboto')))))
            }
          ])),
      expanded: Text.rich(
        TextSpan(
          text: widget.comment,
          style: widget.textStyle ??
              context.textTheme.bodyMedium!.copyWith(
                  color: AppColors.tangaroa,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  letterSpacing: .25,
                  fontFamily: 'Roboto'),
          children: [
            if (widget.comment.length > widget.checkLength) ...{
              const WidgetSpan(
                alignment: PlaceholderAlignment.bottom,
                child: SizedBox(width: 2),
              ),
            }
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
