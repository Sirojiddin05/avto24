import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/extensions/extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/company_reply.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/custom_star_rating.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/more_less_text.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/replied_product.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_header.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_media.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_share_and_like.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class ReviewCard extends StatefulWidget {
  final ReviewEntity review;
  final EdgeInsets? margin;
  final bool canNavigateToUserPage;
  final bool canNavigateToProductPage;
  final Function(ReviewEntity updated) whenEdited;
  final bool hideAdditionalActions;
  final bool isFromCompany;
  final bool ismoretext;
  final bool isShowCardNotification;
  final bool fromNotification;

  const ReviewCard(
      {Key? key,
      required this.review,
      this.ismoretext = false,
      this.canNavigateToUserPage = true,
      this.canNavigateToProductPage = true,
      this.fromNotification = false,
      this.margin,
      required this.whenEdited,
      this.hideAdditionalActions = false,
      this.isShowCardNotification = false,
      this.isFromCompany = false})
      : super(key: key);

  @override
  State<ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends State<ReviewCard> {
  /// --- Methods ---

  /// --- Widgets ---

  Widget get reviewRatingAndText => Column(children: [
        Row(children: [
          CustomStarRating(
            step: 0.5,
            starWidth: 16,
            starMargin: 2,
            starHeight: 16,
            justShow: true,
            starsChanged: (r, c) => {},
            defaultStars: widget.review.rating,
            normalStar: SvgPicture.asset(AppIcons.empty),
            selectedStar: SvgPicture.asset(widget.review.rating.fullRating()),
          ),
          const SizedBox(width: 4),
          Text(MyFunctions.getDate(context, date: widget.review.createdAt),
              style: context.textTheme.labelMedium!.copyWith(color: AppColors.shuttleGrey))
        ]),
        const SizedBox(height: 8),
        MoreLessText(comment: widget.review.comment, ismoreText: widget.ismoretext)
      ]);

  Widget get repliedProduct => widget.review.product.isNotEmpty()
      ? RepliedProduct(
          id: widget.review.product.id,
          image: widget.review.product.image.s100x100,
          title: widget.review.product.name,
          company: widget.review.company.name,
          canNavigateToProductPage: widget.canNavigateToProductPage)
      : Divider(color: AppColors.lavender);

  @override
  Widget build(BuildContext context) =>
      widget.isShowCardNotification || widget.review.status == 0 || widget.review.status == 1
          ? Container(
              margin: widget.margin,
              decoration: BoxDecoration(
                // status: 0-in moderation, 1-approve, 2-rejected by company
                color: AppColors.white,
                boxShadow: widget.isShowCardNotification
                    ? AppColors.notificationSingleReviewShadow
                    : AppColors.componentShadow,
                borderRadius: BorderRadius.circular(16),
                border: widget.isShowCardNotification ? Border.all(color: AppColors.selectedTabBadge, width: 1) : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Display the review header with navigation options.
                  ReviewHeader(
                      review: widget.review,
                      canNavigateToUserPage: widget.canNavigateToUserPage,
                      isFromCompany: widget.isFromCompany,
                      whenEdited: widget.whenEdited,
                      hideAdditionalActions: widget.hideAdditionalActions),
                  Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        repliedProduct,

                        reviewRatingAndText,
                        if (widget.review.answers != null && widget.review.answers!.isNotEmpty)
                          // Display the company reply if available.
                          CompanyReply(
                            companyId: widget.review.company.id,
                            replyId: widget.review.answers!.id,
                            logo: widget.review.company.brandLogo.original,
                            title: widget.review.company.name,
                            text: widget.review.answers!.comment,
                            type: widget.review.company.type,
                            isPrivate: widget.review.company.isPrivate,
                            verified: widget.review.company.verified,
                          ),
                        const SizedBox(height: 8),
                        // Display the review media (images and videos).
                        ReviewMedia(review: widget.review)
                      ])),

                  Divider(color: AppColors.lavender, height: 1),
                  // Display the share and like buttons.
                  // status: 0-in moderation, 1-approve, 2-rejected by company
                  // if (isMine)
                  if (widget.review.status == 0)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12.0, left: 12, top: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.moderation,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(AppIcons.clock),
                                const SizedBox(width: 4),
                                Text(
                                  LocaleKeys.pending.tr()
                                  // context
                                  //     .watch<LocaleBloc>()
                                  //     .state
                                  //     .localeEntity
                                  //     .pending
                                  ,
                                  style: context.textTheme.titleMedium!.copyWith(
                                    color: AppColors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Expanded(child: SizedBox()),
                        ],
                      ),
                    )
                  else if (widget.review.status == 1)
                    ReviewShareAndLike(context: context, review: widget.review)
                ],
              ),
            )
          : const SizedBox();
}
