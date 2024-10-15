import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_image.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:share_plus/share_plus.dart';

class ReviewHeader extends StatefulWidget {
  const ReviewHeader({
    super.key,
    required this.review,
    required this.canNavigateToUserPage,
    required this.isFromCompany,
    required this.whenEdited,
    this.hideAdditionalActions = false,
  });

  final ReviewEntity review;
  final bool canNavigateToUserPage;
  final bool isFromCompany;
  final Function(ReviewEntity updated) whenEdited;
  final bool hideAdditionalActions;

  @override
  State<ReviewHeader> createState() => _ReviewHeaderState();
}

class _ReviewHeaderState extends State<ReviewHeader> {
  onShare() async {
    await Share.share("https://sharh.commeta.uz/"
        // review.shortUrl
        );
  }

  /// --- Widgets ---
  Widget get reviewMoreButton => Padding(
      padding: EdgeInsets.only(right: 12, top: 12),
      child: GestureDetector(
          onTap: onShare,
          child: SvgPicture.asset(AppIcons.shareReview, height: 24)));

  @override
  Widget build(BuildContext c) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (widget.review.isAnonymous) ...{
        WScaleAnimation(
          onTap: () {
            showCupertinoDialog(
                barrierDismissible: true,
                context: context,
                builder: (ctx) {
                  return CupertinoAlertDialog(
                    title: Text('Anonim foydalanuvchi'
                        // context
                        //   .watch<LocaleBloc>()
                        //   .state
                        //   .localeEntity
                        //   .anonymousUser
                        ),
                    content: Text(
                        "Ushbu foydalanuvchi sharhni anonim holda qoldirishni afzal ko'rdi"
                        // context
                        //   .watch<LocaleBloc>()
                        //   .state
                        //   .localeEntity
                        //   .anonymContentDialog
                        ),
                    actions: <Widget>[
                      CupertinoDialogAction(
                        onPressed: () {
                          Navigator.pop(ctx);
                        },
                        isDestructiveAction: false,
                        isDefaultAction: true,
                        child: Text("Yopish"
                            // context
                            //   .watch<LocaleBloc>()
                            //   .state
                            //   .localeEntity
                            //   .closeDialog
                            ),
                      ),
                    ],
                  );
                });
          },
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 8, 0),
            child: Image.asset(AppImages.anonymousUser, width: 40, height: 40),
          ),
        ),
      } else ...{
        Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 8, 0),
            child: WImage(
                width: 40,
                height: 40,
                borderRadius: BorderRadius.circular(20),
                imageUrl: widget.review.user.avatar.s100x100,
                errorWidget:
                    Image.asset(AppImages.userNoPhoto, width: 40, height: 40)))
      },
      Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Tooltip(
          preferBelow: false,
          verticalOffset: 5,
          triggerMode: TooltipTriggerMode.tap,
          showDuration: const Duration(seconds: 2),
          message: widget.review.isAnonymous
              ? 'Anonim foydalanuvchi'
              // context.read<LocaleBloc>().state.localeEntity.anonymousUser
              : isMine
                  ? 'Bu siz'
                  // context.watch<LocaleBloc>().state.localeEntity.thisYou
                  : '',
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: SizedBox(
              width: double.maxFinite,
              child: Text.rich(
                TextSpan(
                  text: isAnonymous,
                  style: context.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: AppColors.prussianBlue,
                    fontFamily: 'Roboto',
                    letterSpacing: 0,
                  ),
                  children: [
                    if (isMine && !widget.review.isAnonymous)
                      WidgetSpan(
                        alignment: PlaceholderAlignment.top,
                        child: Container(
                          margin: const EdgeInsets.only(left: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 3, vertical: 1),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: AppColors.dodgerBlue1),
                          ),
                          child: Text(
                            'Bu siz',
                            // context
                            //     .watch<LocaleBloc>()
                            //     .state
                            //     .localeEntity
                            //     .thisYou,
                            style: context.textTheme.bodySmall!.copyWith(
                              fontSize: 11,
                              height: 1.3,
                              color: AppColors.dodgerBlue1,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
        if (languageRuOrEnglish) ...{
          Row(
            children: [
              Text(
                reviewTo,
                style: context.textTheme.labelMedium!.copyWith(
                    color: AppColors.shuttleGrey,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                    fontFamily: 'Roboto'),
              ),
              Flexible(
                child: Text(
                  widget.review.company.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium!.copyWith(
                    color: AppColors.dodgerBlue1,
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w500,
                    letterSpacing: .5,
                  ),
                ),
              ),
            ],
          ),
        } else ...{
          Row(children: [
            Flexible(
              child: Text(
                widget.review.company.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelMedium!.copyWith(
                  color: AppColors.dodgerBlue1,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w500,
                  letterSpacing: .5,
                ),
              ),
            ),
            Text(
              reviewTo,
              style: context.textTheme.labelMedium!.copyWith(
                  color: AppColors.shuttleGrey,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                  fontFamily: 'Roboto'),
            ),
          ])
        }
      ])),
      reviewMoreButton
    ]);
  }

  bool get canNavigate {
    return (widget.canNavigateToUserPage &&
            !widget.review.isAnonymous &&
            !widget.review.isExternal) &&
        (!widget.review.isMyReview);
  }

  bool get isMine =>
      // context.read<AuthenticationBloc>().state.status.isAuthenticated &&
      widget.review.isMyReview;

  bool get languageRuOrEnglish {
    return StorageRepository.getString(StorageKeys.currentLanguage) == 'ru' ||
        StorageRepository.getString(StorageKeys.currentLanguage) == 'en';
  }

  String get isAnonymous {
    if (widget.review.isAnonymous) {
      return "Anonim foydalanuvchi";
      // context.watch<LocaleBloc>().state.localeEntity.anonymousUser;
    } else if (widget.review.isExternal == true) {
      return widget.review.externalUser.fullName;
    }
    return "${widget.review.user.firstName} ${widget.review.user.lastName}";
  }

  String get reviewTo {
    if (widget.review.product.isNotEmpty()) {
      return " ga ";
      // " ${context.watch<LocaleBloc>().state.localeEntity.reviewToProduct} ";
    }
    return " haqida sharh ";
    // " ${context.watch<LocaleBloc>().state.localeEntity.reviewTo} ";
  }
}
