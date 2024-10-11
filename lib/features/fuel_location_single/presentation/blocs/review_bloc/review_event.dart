part of 'review_bloc.dart';

abstract class ReviewEvent {
  const ReviewEvent();
}

class ResetLocationRegion extends ReviewEvent {}

class GetRecentlyReviewListEvent extends ReviewEvent {}

class GetMoreRecentlyReviewListEvent extends ReviewEvent {}

class CheckTextEvent extends ReviewEvent {
  final String text;
  CheckTextEvent({required this.text});
}

class GetReviewListEvent extends ReviewEvent {
  final String userId;
  final String productId;
  final String companyId;
  final String? shareReview;
  final bool? startFromMyReview;
  final String externalUserId;

  const GetReviewListEvent(
      {this.userId = '',
      this.productId = "",
      this.companyId = '',
      this.shareReview,
      this.startFromMyReview,
      this.externalUserId = ''});
}

class GetMyReviewListEvent extends ReviewEvent {}

class RemoveReviewItemEvent extends ReviewEvent {
  final String id;

  RemoveReviewItemEvent({
    required this.id,
  });
}

class AddNewReviewEvent extends ReviewEvent {
  final String id;
  final String comment;
  final int rating;
  final bool isAnonymous;
  final bool isCompany;
  final bool isProduct;
  final List<MediaEntityLocal> mediaList;
  final Function(ReviewEntity review, int reviewCount) onSuccess;
  final Function(String errorMessage) onError;
  final Function(String errorMessage) onMediaUploadError;
  final ReviewCompanyEntity? reviewCompany;
  // final ProductEntity? reviewProduct;
  // final ReviewUserEntity user;

  const AddNewReviewEvent({
    required this.id,
    required this.comment,
    required this.rating,
    required this.isAnonymous,
    required this.isCompany,
    required this.isProduct,
    required this.mediaList,
    required this.onSuccess,
    required this.onError,
    required this.onMediaUploadError,
    required this.reviewCompany,
    // required this.reviewProduct,
    // required this.user,
  });
}

class DontShowUserReviews extends ReviewEvent {
  final String userId;
  final Function() onSuccess;

  DontShowUserReviews({
    required this.userId,
    required this.onSuccess,
  });
}

class BlockUserEvent extends ReviewEvent {
  final String userId;
  final Function() onSuccess;

  BlockUserEvent({
    required this.userId,
    required this.onSuccess,
  });
}

class AddNewReviewLocallyEvent extends ReviewEvent {
  final ReviewEntity review;

  AddNewReviewLocallyEvent({required this.review});
}

class AddNewReviewWithCompanyEvent extends ReviewEvent {
  final String companyName;
  final String companyAddress;
  final String comment;
  final int rating;
  final bool isAnonymous;
  final List<MediaEntityLocal> mediaList;
  final Function() onSuccess;
  final Function(String errorMessage) onError;
  final Function(String errorMessage) onMediaUploadError;
  final List<double> coordinates;

  const AddNewReviewWithCompanyEvent(
      {required this.companyName,
      required this.companyAddress,
      required this.comment,
      required this.rating,
      required this.isAnonymous,
      required this.mediaList,
      required this.onSuccess,
      required this.onError,
      required this.onMediaUploadError,
      required this.coordinates});
}

class UpdateReviewEvent extends ReviewEvent {
  final String id;
  final String comment;
  final int rating;
  final bool isAnonymous;
  final List<MediaEntityLocal> mediaList;
  final Function(ReviewEntity updatedReview) onSuccess;
  final Function(String errorMessage) onError;
  final Function(String errorMessage) onMediaUploadError;

  UpdateReviewEvent({
    required this.id,
    required this.comment,
    required this.rating,
    required this.isAnonymous,
    required this.mediaList,
    required this.onSuccess,
    required this.onError,
    required this.onMediaUploadError,
  });
}

class UpdateReviewLocallyEvent extends ReviewEvent {
  final ReviewEntity updatedReview;

  UpdateReviewLocallyEvent({
    required this.updatedReview,
  });
}

class RemoveUserReviewsFromList extends ReviewEvent {
  final String userId;

  RemoveUserReviewsFromList({required this.userId});
}

class DeleteReviewEvent extends ReviewEvent {
  final String reviewId;
  final String reasonId;
  final String reasonText;
  final Function() onSuccess;
  final Function(String errorText) onError;

  DeleteReviewEvent({
    required this.onSuccess,
    required this.onError,
    required this.reviewId,
    required this.reasonId,
    required this.reasonText,
  });
}

class GetMoreReviewListEvent extends ReviewEvent {
  final String? userId;

  GetMoreReviewListEvent({this.userId});
}

class GetReasonsEvent extends ReviewEvent {}

class GetRegionListEvent extends ReviewEvent {
  final String search;

  GetRegionListEvent({this.search = ''});
}

class GetMoreRegionListEvent extends ReviewEvent {}

class GetDistrictListEvent extends ReviewEvent {
  final String search;

  GetDistrictListEvent({this.search = ''});
}

class GetMoreDistrictListEvent extends ReviewEvent {}

// class ChooseRegionEvent extends ReviewEvent {
//   final RegionEntity region;

//   ChooseRegionEvent({required this.region});
// }

// class ChooseDistrictEvent extends ReviewEvent {
//   final DistrictEntity district;

//   ChooseDistrictEvent({required this.district});
// }

// class ChooseCategoryEvent extends ReviewEvent {
//   final ReviewCategoryEntity category;

//   ChooseCategoryEvent({required this.category});
// }

class SetAllRegionsEvent extends ReviewEvent {
  String value;

  SetAllRegionsEvent({required this.value});
}

class SetAllDistrictsEvent extends ReviewEvent {
  String value;

  SetAllDistrictsEvent({required this.value});
}

class SetAllCategoriesEvent extends ReviewEvent {
  String value;

  SetAllCategoriesEvent({required this.value});
}

class GetCategoryListEvent extends ReviewEvent {
  final String search;
  final String parent;

  GetCategoryListEvent({this.search = '', this.parent = ''});
}

class GetFacilityListEvent extends ReviewEvent {
  final String search;
  final String parent;

  GetFacilityListEvent({this.search = '', this.parent = ''});
}

class GetReviewLikesListEvent extends ReviewEvent {
  final String id;
  final String limit;

  GetReviewLikesListEvent({this.id = '', this.limit = ''});
}

// class ChangeReviewLikesListEvent extends ReviewEvent {
//   final bool isLiked;
//   final ReviewLikeEntity reviewLikesEntity;

//   ChangeReviewLikesListEvent(
//       {required this.isLiked, required this.reviewLikesEntity});
// }

class GetMoreReviewLikesListEvent extends ReviewEvent {}

class SelectFilterDate extends ReviewEvent {
  final int date;

  SelectFilterDate({required this.date});
}

class SetUrlMediaEvent extends ReviewEvent {
  final List<MediaEntity> mediaList;

  SetUrlMediaEvent(this.mediaList);
}

class GetMedia extends ReviewEvent {
  final ImageSource mediaSource;
  final String videoExceedAlert;

  GetMedia({required this.mediaSource, required this.videoExceedAlert});
}

class RemoveMedia extends ReviewEvent {
  MediaEntityLocal mediaEntity;

  RemoveMedia(this.mediaEntity);
}

class GetMyReactionsList extends ReviewEvent {}

class GetMoreMyReviewListEvent extends ReviewEvent {}

class GetMoreMyReactionsList extends ReviewEvent {}

class OnLikeReactionEvent extends ReviewEvent {
  final String id;

  final bool isLiked;
  final Function() onSuccess;

  final Function(bool like) onError;

  OnLikeReactionEvent(
      {required this.isLiked,
      required this.id,
      required this.onError,
      required this.onSuccess});
}

class FindAndChangeReactionEvent extends ReviewEvent {
  final String reviewId;
  final bool isLiked;

  FindAndChangeReactionEvent({required this.reviewId, required this.isLiked});
}

class CheckUncheckEvent extends ReviewEvent {
  final int index;
  final bool value;

  CheckUncheckEvent({required this.value, required this.index});
}

class AllCategoryCheckEvent extends ReviewEvent {}

class SetRatingsEvent extends ReviewEvent {
  final int index;
  final bool value;

  SetRatingsEvent({required this.value, required this.index});
}

class SetAllRatingsEvent extends ReviewEvent {
  final bool isAllCheck;

  SetAllRatingsEvent({required this.isAllCheck});
}

class SetOnlyMediaEvent extends ReviewEvent {
  final bool value;

  SetOnlyMediaEvent({required this.value});
}

class SetOnlyVerifyUserEvent extends ReviewEvent {
  final bool value;

  const SetOnlyVerifyUserEvent({required this.value});
}

class RemoveChangesEvent extends ReviewEvent {}

// class SetFilterEvent extends ReviewEvent {
//   final String? company;
//   final String? product;
//   final List<RatingEntity2>? ratings;
//   final String? shareReview;
//   final bool? startFromMyReview;
//   final String? userId;

//   SetFilterEvent(
//       {this.ratings,
//       this.company,
//       this.product,
//       this.shareReview,
//       this.startFromMyReview,
//       this.userId});
// }

class ClearFilterEvent extends ReviewEvent {}

class ListenFilterEvent extends ReviewEvent {
  final bool isFilterActivated;

  const ListenFilterEvent({
    required this.isFilterActivated,
  });
}

// class SetSortingTypeEvent extends ReviewEvent {
//   final ReviewSortingTypes sortingType;
//   final String companyId;
//   final String userId;

//   const SetSortingTypeEvent(
//       {required this.companyId,
//       required this.sortingType,
//       required this.userId});
// }

class SetCompanyIdEvent extends ReviewEvent {
  final String companyId;
  final String? shareReview;
  final bool? startFromMyReview;

  const SetCompanyIdEvent(this.companyId,
      {this.shareReview, this.startFromMyReview});
}

class EmitSortTypesEvent extends ReviewEvent {
  final Map<int, String> sortTypes;

  const EmitSortTypesEvent(this.sortTypes);
}

class OnBackEvent extends ReviewEvent {}

class GetCurrentLocationEvent extends ReviewEvent {
  final double lat;
  final double long;
  final Function() onSuccess;

  GetCurrentLocationEvent(
      {required this.onSuccess, required this.lat, required this.long});
}

class GetAddressSearch extends ReviewEvent {
  final String search;

  GetAddressSearch({this.search = ''});
}

class NewReviewWebsocketEvent extends ReviewEvent {
  const NewReviewWebsocketEvent({
    required this.message,
  });

  final String message;
}

class CleanWroteReviewUsersListEvent extends ReviewEvent {}

class GetCompanyImage extends ReviewEvent {
  final ImageSource imageSource;
  GetCompanyImage(this.imageSource);
}

class SaveCroppedCompanyImage extends ReviewEvent {
  final String path;
  SaveCroppedCompanyImage({required this.path});
}
