import 'package:flutter/material.dart';
import 'package:i_watt_app/core/config/app_colors.dart';

enum StaticPagesEnum {
  termsOfUse("terms-of-use"),
  commetaReels("commeta-reels"),
  commetaMedia("commeta-media"),
  verification("verification"),
  commetaReview("commeta-review"),
  privacyPolicy("privacy-policy"),
  ratingCriteria("rating-criteria"),
  sharhHowItWorks("sharh-how-it-works"),
  ratingCategories("rating-categories"),
  commetaReviewHelp("commeta-review-help"),
  sharhEvaluateRules("sharh-evaluate-rules"),
  bestAutSourceCompanies("best-autsorce-companies"),
  commetaReviewAgreement("commeta-review-agreement"),
  userAgreementOfCommetaServices("user-agreement-of-commeta-services"),
  termsOfUseOfLinkedCardsInCommetaServices(
      "terms-of-use-of-linked-cards-in-commeta-services");

  const StaticPagesEnum(this.type);
  final String type;
}

enum ModerationStatusEnum {
  //pending, approved, rejected
  pending(0, 'В модерации', AppColors.moderationBG),
  approved(1, 'Одобрено', AppColors.moderationApproved),
  rejected(2, 'Отклонено', AppColors.moderationRejected);

  const ModerationStatusEnum(this.status, this.value, this.color);

  final int status;
  final String value;
  final Color color;
}

enum MediaType {
  image,
  video;

  bool get isImage => this == image;

  bool get isVideo => this == video;
}
