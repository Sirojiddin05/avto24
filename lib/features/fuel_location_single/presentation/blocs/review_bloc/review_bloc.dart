import 'dart:async';
import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/dobunce_by_id.dart';
import 'package:avto_24_navigator_package/core/util/enums/media_types_enum.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/icon_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity%20copy.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/rating_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_company_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/add_new_review_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/add_or_remove_user_review_reaction_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_review_list_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/upload_file_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_sort_types_enum.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  // late final BlockUserUseCase blockUserUseCase = BlockUserUseCase();
  // late final GetReasonsUseCase getReasonsUseCase = GetReasonsUseCase();
  late final UploadFileUseCase uploadFileUseCase = UploadFileUseCase();
  // late final DeleteReviewUseCase deleteReviewUseCase = DeleteReviewUseCase();
  late final AddNewReviewUseCase addNewReviewUseCase = AddNewReviewUseCase();
  // late final UpdateReviewUseCase updateReviewUseCase = UpdateReviewUseCase();
  // late final GetRegionListUseCase getRegionListUseCase = GetRegionListUseCase();
  late final GetReviewListUseCase getReviewListUseCase = GetReviewListUseCase();
  // late final GetMyReviewListUseCase getMyReviewListUseCase =
  //     GetMyReviewListUseCase();

  // late final GetDistrictListUseCase getDistrictListUseCase =
  //     GetDistrictListUseCase();
  // late final GetCategoryListUseCase getCategoryListUseCase =
  //     GetCategoryListUseCase();
  // late final GetFacilityListUseCase getFacilityListUseCase =
  //     GetFacilityListUseCase();

  // late final GetReviewLikesListUseCase getReviewLikesListUseCase =
  //     GetReviewLikesListUseCase();

  // late final CheckTextUseCase checkTextUseCase = CheckTextUseCase();

  // late final DeleteReviewMediaUseCase deleteReviewMediaUseCase =
  //     DeleteReviewMediaUseCase();
  // late final GetMyReactionsListUseCase getMyReactionsListUseCase =
  //     GetMyReactionsListUseCase();
  // late final GetRecentlyReviewListUseCase getRecentlyReviewListUseCase =
  //     GetRecentlyReviewListUseCase();
  // late final AddNewReviewWithCompanyUseCase addNewReviewWithCompanyUseCase =
  //     AddNewReviewWithCompanyUseCase();
  late final AddOrRemoveUserReviewReactionUseCase addOrRemoveUserReviewReaction =
      AddOrRemoveUserReviewReactionUseCase();
  // final GetCurrentLocationUseCase getCurrentLocationUseCase =
  //     GetCurrentLocationUseCase();
  // final GetAddressSearchUseCase getAddressSearchUseCase =
  //     GetAddressSearchUseCase();

  // final Stream<Map<String, dynamic>> likeStream =
  //     serviceLocator<LikeStream>().stream;
  // final Stream<String> removeReviewFromListStream =
  //     serviceLocator<RemoveReviewFromListStream>().stream;

  ReviewBloc() : super(const ReviewState()) {
    // likeStream.listen((event) {
    //   add(FindAndChangeReactionEvent(
    //       reviewId: event["review_id"], isLiked: event["is_liked"]));
    // });
    // removeReviewFromListStream.listen(
    //   (event) {
    //     add(RemoveUserReviewsFromList(userId: event));
    //   },
    // );

    //Events
    on<GetMedia>(_getMedia);
    // on<OnBackEvent>(_onBack);
    on<RemoveMedia>(_removeMedia);
    // on<BlockUserEvent>(_blockUser);
    // on<SetRatingsEvent>(_setRatings);
    // on<ClearFilterEvent>(_clearFilter);
    // on<ListenFilterEvent>(_listenFilter);
    // on<SetUrlMediaEvent>(_setUrlMedias);
    // on<UpdateReviewEvent>(_updateReview);
    // on<GetReasonsEvent>(_getReasonEvent);
    on<AddNewReviewEvent>(_addNewReview);
    // on<SetOnlyMediaEvent>(_setOnlyMedia);
    // on<CheckUncheckEvent>(_checkUncheck);
    on<GetReviewListEvent>(_getReviewList);
    // on<GetMyReviewListEvent>(_getMyReviewList);
    // on<GetMoreMyReviewListEvent>(_getMoreMyReviewList);
    // on<SetAllRatingsEvent>(_setAllRatings);
    // on<RemoveChangesEvent>(_removeChanges);
    // on<GetRegionListEvent>(_getRegionList);
    // on<SetAllRegionsEvent>(_setAllRegions);
    // on<EmitSortTypesEvent>(_emitSortTypes);
    // on<SetCompanyIdEvent>(_setCompanyEvent);
    // on<GetMyReactionsList>(_getMyReactions);
    // on<SelectFilterDate>(_selectFilterDate);
    // on<DeleteReviewEvent>(_deleteReviewEvent);
    // on<SetOnlyVerifyUserEvent>(_setVerifyUser);
    // on<GetCategoryListEvent>(_getCategoryList);
    // on<GetFacilityListEvent>(_getFacilityList);

    // on<GetReviewLikesListEvent>(_getReviewLikesList);
    // on<GetMoreReviewLikesListEvent>(_getMoreReviewLikesList);

    // on<GetDistrictListEvent>(_getDistrictList);
    // on<SetAllDistrictsEvent>(_setAllDistricts);
    // // on<SetSortingTypeEvent>(_selectSortingType);
    // on<AllCategoryCheckEvent>(_allCategoryCheck);

    // on<RemoveReviewItemEvent>(_removeReviewItem);
    // on<SetAllCategoriesEvent>(_setAllCategories);
    // on<DontShowUserReviews>(_dontShowUserReviews);
    on<GetMoreReviewListEvent>(_getMoreReviewList);
    // on<GetMoreRegionListEvent>(_getMoreRegionList);
    // on<GetMoreMyReactionsList>(_getMoreMyReactions);
    // on<GetMoreDistrictListEvent>(_getMoreDistrictList);
    // on<UpdateReviewLocallyEvent>(_updateReviewLocally);
    // on<AddNewReviewLocallyEvent>(_addNewReviewLocally);
    // on<FindAndChangeReactionEvent>(_findAndChangeReaction);
    // on<GetRecentlyReviewListEvent>(_getRecentlyReviewList);
    // on<RemoveUserReviewsFromList>(_removeUserReviewsFromList);
    // on<AddNewReviewWithCompanyEvent>(_addNewReviewWithCompany);
    // on<GetMoreRecentlyReviewListEvent>(_getMoreRecentlyReviewList);
    // on<GetCurrentLocationEvent>(_getCurrentLocation);

    on<OnLikeReactionEvent>(_onLikeReaction,
        transformer: debounceById(const Duration(seconds: 1), (event) => event.id));

    // on<NewReviewWebsocketEvent>(_newReviewWebSocketChannel);
    // on<CleanWroteReviewUsersListEvent>(_cleanWroteReviewUsersList);
    // on<ResetLocationRegion>(onResetLocationRegion);
    // on<GetCompanyImage>(getCompanyImage);
    // on<SaveCroppedCompanyImage>(saveCroppedCompanyImage);
  }

  // saveCroppedCompanyImage(SaveCroppedCompanyImage event, emit) {
  //   emit(state.copyWith(companyImagePath: event.path));
  // }

  // _dontShowUserReviews(DontShowUserReviews event, emit) async {
  //   final result = await blockUserUseCase(BlocUserParams(
  //       userId: event.userId, type: BlockUserType.onlyRestrictReviews));
  //   if (result.isRight) {
  //     serviceLocator<RemoveReviewFromListStream>().sink.add(event.userId);
  //     event.onSuccess();
  //   } else {
  //     Fluttertoast.showToast(
  //         msg: '${somethingWentWrong()}: ${result.left.statusCode ?? ''}');
  //   }
  // }

  // _blockUser(BlockUserEvent event, emit) async {
  //   final result = await blockUserUseCase(
  //       BlocUserParams(userId: event.userId, type: BlockUserType.fullBlock));
  //   if (result.isRight) {
  //     serviceLocator<RemoveReviewFromListStream>().sink.add(event.userId);
  //     event.onSuccess();
  //   } else {
  //     Fluttertoast.showToast(
  //         msg: '${somethingWentWrong()}: ${result.left.statusCode ?? ''}');
  //   }
  // }

  //Handlers

  // _clearFilter(event, emit) {
  //   final ratings = [...state.ratings];
  //   for (int i = 0; i < ratings.length; i++) {
  //     ratings[i] = ratings[i].copyWith(isChecked: false);
  //   }
  //   emit(state.copyWith(
  //       selectedDate: -1,
  //       ratings: [...ratings],
  //       selectedSortType: ReviewSortingTypes.date));
  // }

  // _selectSortingType(SetSortingTypeEvent event, Emitter<ReviewState> emit) {
  //   emit(state.copyWith(
  //       selectedSortType: event.sortingType, company: event.companyId));
  //   add(SetFilterEvent(userId: event.userId));
  // }

  // _setCompanyEvent(SetCompanyIdEvent event, Emitter<ReviewState> emit) {
  //   emit(state.copyWith(company: event.companyId));
  //   add(SetFilterEvent(
  //     shareReview: event.shareReview,
  //     startFromMyReview: event.startFromMyReview,
  //   ));
  // }

  // _removeReviewItem(RemoveReviewItemEvent event, emit) async {
  //   List<ReviewEntity> reviews = List.from(state.reviewsList);

  //   reviews.removeWhere((element) => element.id == event.id);
  //   emit(state.copyWith(reviewsList: reviews));
  // }

  _getReviewList(GetReviewListEvent event, Emitter<ReviewState> emit) async {
    emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.inProgress));
    if (event.companyId.isEmpty) {
      emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.success));
      return;
    }
    final result = await getReviewListUseCase.call(ReviewParams(
        user: event.userId,
        product: event.productId,
        company: event.companyId,
        shareReview: event.shareReview,
        startFromMyReview: event.startFromMyReview,
        externalUserId: event.externalUserId));
    if (result.isRight) {
      emit(state.copyWith(
          reviewListStatus: FormzSubmissionStatus.success,
          reviewsList: result.right.results,
          reviewsNext: result.right.next,
          reviewsFetchMore: result.right.next != null,
          isFiltered: false,
          reviewCount: result.right.count,
          isButtonDisabled: true));
    } else {
      emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.failure));
    }
    emit(state.copyWith(ratings: [
      const RatingEntity2(ratingGte: 1, ratingLte: 1.99, isChecked: true),
      const RatingEntity2(ratingGte: 2, ratingLte: 2.99, isChecked: true),
      const RatingEntity2(ratingGte: 3, ratingLte: 3.99, isChecked: true),
      const RatingEntity2(ratingGte: 4, ratingLte: 4.5, isChecked: true),
      const RatingEntity2(ratingGte: 5, ratingLte: 5, isChecked: true),
    ]));
  }

  _getMoreReviewList(GetMoreReviewListEvent event, emit) async {
    emit(state.copyWith(reviewFetchMoreListStatus: FormzSubmissionStatus.inProgress));
    final result = await getReviewListUseCase.call(ReviewParams(next: state.reviewsNext, user: event.userId));
    if (result.isRight) {
      emit(state.copyWith(
          reviewFetchMoreListStatus: FormzSubmissionStatus.success,
          reviewsList:
              result.right.previous == null ? result.right.results : [...state.reviewsList, ...result.right.results],
          reviewsFetchMore: result.right.next != null,
          reviewCount: result.right.count,
          reviewsNext: result.right.next));
    } else {
      emit(state.copyWith(reviewFetchMoreListStatus: FormzSubmissionStatus.failure));
    }
  }

  // _getMyReviewList(
  //     GetMyReviewListEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getMyReviewListUseCase.call(null);
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         reviewListStatus: FormzSubmissionStatus.success,
  //         reviewsList: result.right.results,
  //         reviewsNext: result.right.next,
  //         reviewsFetchMore: result.right.next != null,
  //         isFiltered: false,
  //         isButtonDisabled: true));
  //   } else {
  //     emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.failure));
  //   }
  //   emit(state.copyWith(ratings: [
  //     const RatingEntity2(ratingGte: 1, ratingLte: 1.99, isChecked: true),
  //     const RatingEntity2(ratingGte: 2, ratingLte: 2.99, isChecked: true),
  //     const RatingEntity2(ratingGte: 3, ratingLte: 3.99, isChecked: true),
  //     const RatingEntity2(ratingGte: 4, ratingLte: 4.5, isChecked: true),
  //     const RatingEntity2(ratingGte: 5, ratingLte: 5, isChecked: true),
  //   ]));
  // }

  // _getMoreMyReviewList(GetMoreMyReviewListEvent event, emit) async {
  //   emit(state.copyWith(
  //       reviewFetchMoreListStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getMyReviewListUseCase.call(state.reviewsNext);
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         reviewFetchMoreListStatus: FormzSubmissionStatus.success,
  //         reviewsList: result.right.previous == null
  //             ? result.right.results
  //             : [...state.reviewsList, ...result.right.results],
  //         reviewsFetchMore: result.right.next != null,
  //         reviewsNext: result.right.next));
  //   } else {
  //     emit(state.copyWith(
  //         reviewFetchMoreListStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _emitSortTypes(EmitSortTypesEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(sortTypes: event.sortTypes));
  // }

  // _deleteReviewEvent(DeleteReviewEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(deleteReviewStatus: FormzSubmissionStatus.inProgress));
  //   final result = await deleteReviewUseCase(DelReviewParams(
  //       reviewId: event.reviewId,
  //       reasonId: event.reasonId,
  //       reasonText: event.reasonText));
  //   if (result.isRight) {
  //     event.onSuccess();
  //     emit(
  //       state.copyWith(deleteReviewStatus: FormzSubmissionStatus.success),
  //     );
  //   } else {
  //     event.onError(result.left.errorMessage ?? 'server failure');
  //     emit(state.copyWith(deleteReviewStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  _addNewReview(AddNewReviewEvent event, Emitter<ReviewState> emit) async {
    emit(state.copyWith(addNewReviewStatus: FormzSubmissionStatus.inProgress));
    List<String> mediaIdList = [];
    List<String> mediaUrlList = [];
    for (var media in event.mediaList) {
      final mediaResult = await uploadFileUseCase(media.mediaUrl);
      if (mediaResult.isRight) {
        mediaIdList.add(mediaResult.right.id!);
        mediaUrlList.add(mediaResult.right.file!);
      } else {
        event.onMediaUploadError(media.mediaUrl);
      }
    }
    final result = await addNewReviewUseCase(AddReviewParams(
        id: event.id,
        comment: event.comment,
        isCompany: event.isCompany,
        isProduct: event.isProduct,
        mediaIdList: mediaIdList,
        rating: event.rating,
        isAnonymous: event.isAnonymous));
    if (result.isRight) {
      var newReview = ReviewEntity(
        id: result.right.id,
        answers: const AnswerEntity(),
        company: event.reviewCompany ?? const ReviewCompanyEntity(),
        // product: event.reviewProduct ?? const ProductEntity(),
        parent: '',
        isAnonymous: event.isAnonymous,
        // user: event.user,
        comment: event.comment,
        rating: event.rating.toDouble(),
        likesCount: 0,
        isLiked: false,
        isMyReview: true,
        status: 0,
        canEdit: true,
        canDelete: true,
        createdAt: DateTime.now().toString(),
        media: mediaUrlList
            .map(
              (e) => MediaEntity(
                media: IconEntity(
                  original: e,
                  s100x100: e,
                  s500x500: e,
                  s1000x1000: e,
                ),
              ),
            )
            .toList(),
      );
      event.onSuccess(newReview, result.right.userReviewCount);
      emit(state.copyWith(addNewReviewStatus: FormzSubmissionStatus.success));
    } else {
      emit(state.copyWith(addNewReviewStatus: FormzSubmissionStatus.failure));
      event.onError(result.left.errorMessage!);
    }
  }

  // _addNewReviewWithCompany(
  //     AddNewReviewWithCompanyEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(addNewReviewStatus: FormzSubmissionStatus.inProgress));
  //   List<String> mediaList = [];
  //   String? avatarId;
  //   String? avatarUrl;
  //   for (var media in event.mediaList) {
  //     final mediaResult = await uploadFileUseCase(media.mediaUrl);
  //     if (mediaResult.isRight) {
  //       mediaList.add(mediaResult.right.id!);
  //     } else {
  //       event.onMediaUploadError(media.mediaUrl);
  //     }
  //   }
  //   if (state.companyImagePath.isNotEmpty) {
  //     var res = await uploadFileUseCase(state.companyImagePath);
  //     if (res.isRight) {
  //       avatarId = res.right.id;
  //       avatarUrl = res.right.file;
  //     }
  //   }
  //   final result = await addNewReviewWithCompanyUseCase(
  //       AddReviewWithCompanyParams(
  //           companyAddress: event.companyAddress,
  //           companyImage: avatarId,
  //           coordinates: event.coordinates,
  //           companyName: event.companyName,
  //           comment: event.comment,
  //           mediaIdList: mediaList,
  //           rating: event.rating,
  //           isAnonymous: event.isAnonymous));
  //   if (result.isRight) {
  //     emit(
  //       state.copyWith(addNewReviewStatus: FormzSubmissionStatus.success),
  //     );
  //     event.onSuccess();
  //   } else {
  //     emit(state.copyWith(addNewReviewStatus: FormzSubmissionStatus.failure));
  //     event.onError(result.left.errorMessage!);
  //   }
  // }

  // _chooseRegion(event, emit) async {
  //   emit(state.copyWith(
  //       selectedRegion2: event.region,
  //       isButtonDisabled: false,
  //       allRegions: '',
  //       isClearDisabled: false,
  //       isRegionChanged: false));
  // }

  // _chooseDistrict(event, emit) async {
  //   emit(state.copyWith(
  //       isButtonDisabled: false,
  //       allDistricts: '',
  //       isClearDisabled: false,
  //       selectedDistrict2: event.district,
  //       isDistrictChanged: false));
  // }

  // _getCategoryList(event, emit) async {
  //   emit(state.copyWith(categoryStatus: FormzSubmissionStatus.inProgress));
  //   final Either<Failure, List<ReviewCategoryEntity>> result;
  //   if (event.search.isNotEmpty) {
  //     result = await getCategoryListUseCase
  //         .call(CategoryParams(search: event.search));
  //   } else {
  //     result = await getCategoryListUseCase.call(const CategoryParams());
  //   }
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         categoryStatus: FormzSubmissionStatus.success,
  //         categories: result.right));
  //   } else {
  //     emit(state.copyWith(categoryStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _getFacilityList(event, emit) async {
  //   emit(state.copyWith(facilityStatus: FormzSubmissionStatus.inProgress));
  //   final Either<Failure, List<FuturesEntity>> result;
  //   if (event.search.isNotEmpty) {
  //     result = await getFacilityListUseCase
  //         .call(FuturesParams(search: event.search));
  //   } else {
  //     result = await getFacilityListUseCase.call(const FuturesParams());
  //   }
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         facilityStatus: FormzSubmissionStatus.success,
  //         futures: result.right));
  //   } else {
  //     emit(state.copyWith(facilityStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _getReviewLikesList(
  //     GetReviewLikesListEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(reviewLikesStatus: FormzSubmissionStatus.inProgress));
  //   final Either<Failure, GenericPagination<ReviewLikeEntity>> result;

  //   if (event.limit.isNotEmpty) {
  //     result = await getReviewLikesListUseCase
  //         .call(ReviewLikesParams(id: event.id, limit: event.limit));
  //   } else {
  //     result =
  //         await getReviewLikesListUseCase.call(ReviewLikesParams(id: event.id));
  //   }
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         reviewLikesStatus: FormzSubmissionStatus.success,
  //         reviewLikes: result.right.results,
  //         reviewsLikesNext: result.right.next,
  //         reviewsLikesFetchMore: result.right.next != null));
  //   } else {
  //     emit(state.copyWith(reviewLikesStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _getMoreReviewLikesList(GetMoreReviewLikesListEvent event, emit) async {
  //   emit(state.copyWith(
  //       reviewLikesFetchMoreListStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getReviewLikesListUseCase
  //       .call(ReviewLikesParams(next: state.reviewsLikesNext));
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         reviewLikesFetchMoreListStatus: FormzSubmissionStatus.success,
  //         reviewLikes: result.right.previous == null
  //             ? result.right.results
  //             : [...state.reviewLikes, ...result.right.results],
  //         reviewsLikesFetchMore: result.right.next != null,
  //         reviewsLikesNext: result.right.next));
  //   } else {
  //     emit(state.copyWith(
  //         reviewLikesFetchMoreListStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // List<ReviewLikeEntity> _addReviewLikesList(
  //     List<ReviewLikeEntity> reviewLikesList,
  //     ReviewLikeEntity reviewLikeEntity) {
  //   if (reviewLikesList.any((existingreviewLikesEntity) =>
  //       existingreviewLikesEntity.user.id == reviewLikeEntity.user.id))
  //     return reviewLikesList;

  //   try {
  //     reviewLikesList.insert(0, reviewLikeEntity);
  //   } catch (e) {
  //     print("my error is $e");
  //   }

  //   return reviewLikesList;
  // }

  // List<ReviewLikeEntity> _removeLikesList(
  //     List<ReviewLikeEntity> reviewLikesList,
  //     ReviewLikeEntity reviewLikeEntity) {
  //   reviewLikesList.removeWhere((existingreviewLikesEntity) =>
  //       existingreviewLikesEntity.user.id == reviewLikeEntity.user.id);

  //   return reviewLikesList;
  // }

  // _changeReviewLikesList(ChangeReviewLikesListEvent event, emit) {
  //   emit(state.copyWith(reviewLikesStatus: FormzSubmissionStatus.inProgress));

  //   List<ReviewLikeEntity> reviewLikes = [...state.reviewLikes];

  //   if (event.isLiked) {
  //     reviewLikes = _addReviewLikesList(reviewLikes, event.reviewLikesEntity);
  //   } else {
  //     reviewLikes = _removeLikesList(reviewLikes, event.reviewLikesEntity);
  //   }

  //   emit(state.copyWith(
  //       reviewLikesStatus: FormzSubmissionStatus.success,
  //       reviewLikes: reviewLikes));
  // }

  // _chooseCategory(event, emit) async {
  //   emit(state.copyWith(selectedCategory2: event.category));
  //   List<ChildCategoryEntity2> selected = [];
  //   for (int i = 0; i < event.category.children.length; i++) {
  //     selected.add(ChildCategoryEntity2(
  //         id: state.selectedCategory2.children[i].id,
  //         title: state.selectedCategory2.children[i].title,
  //         isChecked: true));
  //   }

  //   emit(state.copyWith(
  //     isSelected2: selected,
  //     isButtonDisabled: false,
  //     allCategories: '',
  //     isClearDisabled: false,
  //     isCategoryChanged: false,
  //     isAllCategoryCheck: true,
  //   ));
  // }

  // _setAllCategories(event, emit) async {
  //   emit(state.copyWith(
  //     allCategories: state.allCategories.isEmpty ? event.value : '',
  //     isSelected2: [],
  //     isFiltered: true,
  //     isClearDisabled: false,
  //     isButtonDisabled: false,
  //     selectedCategory2: const ReviewCategoryEntity(),
  //   ));
  // }

  // _setAllDistricts(event, emit) async {
  //   emit(state.copyWith(
  //       allDistricts: state.allDistricts.isEmpty ? event.value : ''));
  // }

  // _setAllRegions(event, emit) async {
  //   emit(state.copyWith(
  //       allRegions: state.allRegions.isEmpty ? event.value : ''));
  // }

  // _selectFilterDate(event, emit) async {
  //   emit(state.copyWith(selectedDate: event.date));

  //   var today = Jiffy.now().dateTime.toString().substring(0, 10);
  //   switch (state.selectedDate) {
  //     case 0:
  //       emit(state.copyWith(startDate: '', endDate: today));
  //       break;
  //     case 1:
  //       {
  //         emit(state.copyWith(
  //             startDate: Jiffy.now()
  //                 .subtract(days: 1)
  //                 .dateTime
  //                 .toString()
  //                 .substring(0, 10),
  //             endDate: today));
  //         break;
  //       }
  //     case 2:
  //       {
  //         emit(state.copyWith(
  //             startDate: Jiffy.now()
  //                 .subtract(days: 7)
  //                 .dateTime
  //                 .toString()
  //                 .substring(0, 10),
  //             endDate: today));
  //         break;
  //       }
  //     case 3:
  //       {
  //         emit(state.copyWith(
  //             startDate: Jiffy.now()
  //                 .subtract(months: 1)
  //                 .dateTime
  //                 .toString()
  //                 .substring(0, 10),
  //             endDate: today));
  //         break;
  //       }
  //     case 4:
  //       {
  //         emit(state.copyWith(
  //             startDate: Jiffy.now()
  //                 .subtract(months: 3)
  //                 .dateTime
  //                 .toString()
  //                 .substring(0, 10),
  //             endDate: today));
  //         break;
  //       }
  //     case 5:
  //       {
  //         emit(state.copyWith(
  //             startDate: Jiffy.now()
  //                 .subtract(months: 6)
  //                 .dateTime
  //                 .toString()
  //                 .substring(0, 10),
  //             endDate: today));
  //         break;
  //       }
  //     case 6:
  //       {
  //         emit(state.copyWith(
  //             startDate: Jiffy.now()
  //                 .subtract(years: 1)
  //                 .dateTime
  //                 .toString()
  //                 .substring(0, 10),
  //             endDate: today));
  //         break;
  //       }
  //   }
  //   emit(state.copyWith(
  //     isButtonDisabled: false,
  //     isClearDisabled: false,
  //     isDateChanged: true,
  //   ));
  // }

  _removeMedia(RemoveMedia event, Emitter<ReviewState> emit) {
    List<MediaEntityLocal> mediaItems = [];
    for (var element in state.mediaEntities) {
      if (element == event.mediaEntity) {
        if (event.mediaEntity.isUrl) {
          mediaItems.add(
            MediaEntityLocal(
              id: element.id,
              mediaUrl: element.mediaUrl,
              mediaType: element.mediaType,
              uint8list: element.uint8list,
              isUrl: true,
              isDeleted: true,
            ),
          );
        } else {
          continue;
        }
      } else {
        mediaItems.add(
          MediaEntityLocal(
            id: element.id,
            mediaUrl: element.mediaUrl,
            mediaType: element.mediaType,
            uint8list: element.uint8list,
            isUrl: element.isUrl,
            isDeleted: element.isDeleted,
          ),
        );
      }
    }
    // if(event.mediaEntity.isUrl) {
    //   mediaItems.remove(event.mediaEntity);
    // }
    emit(state.copyWith(mediaEntities: mediaItems));
  }

  _getMedia(GetMedia event, Emitter<ReviewState> emit) async {
    final ImagePicker picker = ImagePicker();
    XFile? file;

    try {
      if (event.mediaSource == ImageSource.camera) {
        file = await picker.pickImage(source: event.mediaSource);
      } else {
        file = await picker.pickMedia();
      }
      if (file != null) {
        emit(state.copyWith(getMediaState: FormzSubmissionStatus.inProgress));

        if (file.path.toLowerCase().contains(".mp4") ||
            file.path.toLowerCase().contains(".mov") ||
            file.path.toLowerCase().contains(".avi")) {
          var videoSize = await file.length();
          if (videoSize <= AppConstants.reviewVideoMaxSize) {
            final uint8list = await VideoThumbnail.thumbnailData(
              video: file.path,
              imageFormat: ImageFormat.JPEG,
            );
            var mediaItems = [...state.mediaEntities];
            mediaItems.add(MediaEntityLocal(
              mediaUrl: file.path,
              mediaType: MediaType.video,
              uint8list: uint8list!,
            ));
            emit(state.copyWith(mediaEntities: mediaItems));
          } else {
            // Fluttertoast.showToast(msg: event.videoExceedAlert);
          }
        }
        if (file.path.toLowerCase().contains(".jpg") ||
            file.path.toLowerCase().contains(".jpeg") ||
            file.path.toLowerCase().contains(".png")) {
          var mediaItems = [...state.mediaEntities];
          final croppedFile = await ImageCropper().cropImage(
            sourcePath: file.path,
            compressFormat: ImageCompressFormat.jpg,
            compressQuality: 100,
            uiSettings: [
              AndroidUiSettings(
                  toolbarTitle: '',
                  toolbarColor: Colors.white,
                  toolbarWidgetColor: Colors.black,
                  initAspectRatio: CropAspectRatioPreset.original,
                  lockAspectRatio: false),
              IOSUiSettings(
                title: '',
              ),
            ],
          );
          if (croppedFile != null) {
            Uint8List uint8list = await croppedFile.readAsBytes();
            mediaItems.add(MediaEntityLocal(
              mediaUrl: croppedFile.path,
              mediaType: MediaType.image,
              uint8list: uint8list,
            ));
          }
          emit(state.copyWith(mediaEntities: mediaItems));
        }
        emit(state.copyWith(getMediaState: FormzSubmissionStatus.success));
      } else {
        emit(state.copyWith(getMediaState: FormzSubmissionStatus.failure));
      }
    } catch (e) {
      emit(state.copyWith(getMediaState: FormzSubmissionStatus.failure));
    }
  }

  // _setUrlMedias(SetUrlMediaEvent event, Emitter<ReviewState> emit) async {
  //   List<MediaEntityLocal> newList = [];
  //   for (var media in event.mediaList) {
  //     if (media.media.original.toLowerCase().contains(".mp4") ||
  //         media.media.original.toLowerCase().contains(".mov") ||
  //         media.media.original.toLowerCase().contains(".avi")) {
  //       final uint8list = await VideoThumbnail.thumbnailData(
  //         video: media.media.original,
  //         imageFormat: ImageFormat.WEBP,
  //         quality: 100,
  //       );
  //       newList.add(MediaEntityLocal(
  //         id: media.id,
  //         mediaUrl: media.media.original,
  //         mediaType: MediaType.video,
  //         uint8list: uint8list,
  //         isUrl: true,
  //       ));
  //     }
  //     if (media.media.original.toLowerCase().contains(".jpg") ||
  //         media.media.original.toLowerCase().contains(".jpeg") ||
  //         media.media.original.toLowerCase().contains(".svg") ||
  //         media.media.original.toLowerCase().contains(".png")) {
  //       newList.add(MediaEntityLocal(
  //         id: media.id,
  //         mediaUrl: media.media.original,
  //         mediaType: MediaType.image,
  //         isUrl: true,
  //       ));
  //     }
  //   }
  //   emit(state.copyWith(mediaEntities: newList));
  // }

  // _getMyReactions(GetMyReactionsList event, emit) async {
  //   emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getMyReactionsListUseCase.call(GetMyReactionsParams());
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         reviewListStatus: FormzSubmissionStatus.success,
  //         reviewsList: result.right.results,
  //         reviewsNext: result.right.next,
  //         reviewsFetchMore: result.right.next != null));
  //   } else {
  //     emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _getMoreMyReactions(event, emit) async {
  //   emit(state.copyWith(
  //       reviewFetchMoreListStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getMyReactionsListUseCase
  //       .call(GetMyReactionsParams(next: state.reviewsNext));
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //       reviewFetchMoreListStatus: FormzSubmissionStatus.success,
  //       reviewsList: result.right.previous == null
  //           ? result.right.results
  //           : [...state.reviewsList, ...result.right.results],
  //       reviewsNext: result.right.next,
  //       reviewsFetchMore: result.right.next != null,
  //     ));
  //   } else {
  //     emit(state.copyWith(
  //         reviewFetchMoreListStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  _onLikeReaction(OnLikeReactionEvent event, emit) async {
    emit(state.copyWith(onLikeReviewStatus: FormzSubmissionStatus.inProgress));

    final result =
        await addOrRemoveUserReviewReaction(AddOrRemoveUserReviewReactionParams(id: event.id, isLiked: event.isLiked));
    if (result.isRight) {
      event.onSuccess();
      emit(state.copyWith(onLikeReviewStatus: FormzSubmissionStatus.success));
    }
    if (result.isLeft) {
      event.onError(event.isLiked);
      emit(state.copyWith(onLikeReviewStatus: FormzSubmissionStatus.failure));
    }
  }

  _findAndChangeReaction(FindAndChangeReactionEvent event, emit) {
    List<ReviewEntity> reviews = List.from(state.reviewsList);
    var index = reviews.indexWhere((element) => element.id == event.reviewId);
    if (index >= 0) {
      var selectedReview = reviews[index];

      int likesCount = selectedReview.likesCount + (event.isLiked ? 1 : -1);
      reviews[index] = selectedReview.copyWith(isLiked: event.isLiked, likesCount: likesCount);

      emit(state.copyWith(reviewsList: reviews));
    }
  }

  // _updateReview(UpdateReviewEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(updateReviewStatus: FormzSubmissionStatus.inProgress));
  //   List<String> mediaIdList = [];
  //   List<String> mediaUrlList = [];
  //   for (var media in event.mediaList) {
  //     if (!media.isUrl) {
  //       final mediaResult = await uploadFileUseCase(media.mediaUrl);
  //       if (mediaResult.isRight) {
  //         mediaIdList.add(mediaResult.right.id!);
  //         mediaUrlList.add(mediaResult.right.file!);
  //       } else {
  //         event.onMediaUploadError(media.mediaUrl);
  //       }
  //     }
  //     if (media.isDeleted) {
  //       final mediaResult = await deleteReviewMediaUseCase(media.id);
  //       if (mediaResult.isLeft) {
  //         event.onMediaUploadError(media.mediaUrl);
  //       }
  //     } else if (media.isUrl) {
  //       mediaUrlList.add(media.mediaUrl);
  //     }
  //   }
  //   final result = await updateReviewUseCase(
  //     UpdateReviewParams(
  //       id: event.id,
  //       comment: event.comment,
  //       mediaIdList: mediaIdList,
  //       rating: event.rating,
  //       isAnonymous: event.isAnonymous,
  //     ),
  //   );
  //   if (result.isRight) {
  //     var updatedReview =
  //         state.reviewsList.where((element) => element.id == event.id).first;
  //     updatedReview = updatedReview.copyWith(
  //       rating: event.rating.toDouble(),
  //       comment: event.comment,
  //       isAnonymous: event.isAnonymous,
  //       media: mediaUrlList
  //           .map(
  //             (e) => MediaEntity(
  //               media: IconEntity(
  //                 original: e,
  //                 s100x100: e,
  //                 s500x500: e,
  //                 s1000x1000: e,
  //               ),
  //             ),
  //           )
  //           .toList(),
  //     );
  //     emit(state.copyWith(updateReviewStatus: FormzSubmissionStatus.success));
  //     event.onSuccess(updatedReview);
  //   } else {
  //     emit(state.copyWith(updateReviewStatus: FormzSubmissionStatus.failure));
  //     event.onError(result.left.errorMessage!);
  //   }
  // }

  // _updateReviewLocally(
  //     UpdateReviewLocallyEvent event, Emitter<ReviewState> emit) async {
  //   List<ReviewEntity> reviews = List.from(state.reviewsList);
  //   reviews = reviews.map((e) {
  //     if (e.id == event.updatedReview.id) {
  //       return event.updatedReview;
  //     }
  //     return e;
  //   }).toList();
  //   emit(state.copyWith(reviewsList: reviews));
  // }

  // _checkUncheck(CheckUncheckEvent event, Emitter<ReviewState> emit) async {
  //   List<ChildCategoryEntity2> list = List.from(state.isSelected2);
  //   var counter = 0;
  //   for (int i = 0; i < state.isSelected2.length; i++) {
  //     if (i == event.index) {
  //       list[i].isChecked = event.value;
  //     }
  //     if (state.isSelected2[i].isChecked) {
  //       counter++;
  //     }
  //   }
  //   emit(state.copyWith(isSelected2: list));
  //   if (state.isAllCategoryCheck) {
  //     emit(state.copyWith(isAllCategoryCheck: false));
  //   }
  //   if (state.isSelected2.length == counter) {
  //     emit(state.copyWith(isAllCategoryCheck: true));
  //   }
  //   emit(state.copyWith(isButtonDisabled: false, isClearDisabled: false));
  // }

  // _allCategoryCheck(
  //     AllCategoryCheckEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(isAllCategoryCheck: !state.isAllCategoryCheck));
  //   var list = state.isSelected2;
  //   if (state.isAllCategoryCheck) {
  //     for (int i = 0; i < state.isSelected2.length; i++) {
  //       list[i].isChecked = true;
  //     }
  //   } else {
  //     for (int i = 0; i < state.isSelected2.length; i++) {
  //       list[i].isChecked = false;
  //     }
  //   }
  //   emit(state.copyWith(
  //       isSelected: list, isButtonDisabled: false, isClearDisabled: false));
  // }

  // _setRatings(SetRatingsEvent event, Emitter<ReviewState> emit) async {
  //   final List<RatingEntity2> ratingList;
  //   // if (state.isRatingChanged) {
  //   //   ratingList = [...state.ratings2];
  //   // } else {
  //   ratingList = [...state.ratings];
  //   // }
  //   ratingList[event.index] =
  //       ratingList[event.index].copyWith(isChecked: event.value);
  //   emit(state.copyWith(
  //       ratings: [...ratingList],
  //       isButtonDisabled: false,
  //       isClearDisabled: false,
  //       isRatingChanged: false,
  //       isAllRatingsCheck: false));
  // }

  // _onBack(OnBackEvent event, Emitter<ReviewState> emit) async {
  //   final ratingList = [...state.ratings];
  //   var counter = 0;
  //   for (int i = 0; i < 5; i++) {
  //     ratingList[i] = ratingList[i].copyWith(isChecked: false);
  //     if (ratingList[i].isChecked) {
  //       counter++;
  //     }
  //   }
  //   if (counter == 4) {
  //     emit(state.copyWith(isAllRatingsCheck: true));
  //   } else {
  //     emit(state.copyWith(isAllRatingsCheck: false));
  //   }

  //   emit(state.copyWith(
  //     isRatingChanged: true,
  //     ratings: [...ratingList],
  //     isDateChanged: false,
  //     isRegionChanged: false,
  //     selectedDate2: state.selectedDate,
  //     selectedRegion2: state.selectedRegion,
  //     selectedDistrict2: state.selectedDistrict,
  //     selectedCategory2: state.selectedCategory,
  //     isSelected2: [...state.isSelected],
  //     isVerifyUserChanged: false,
  //     isReviewMediaChanged: false,
  //     onlyVerifyUser2: state.onlyVerifyUser,
  //     onlyMedia2: state.onlyMedia,
  //   ));
  // }

  // _setAllRatings(SetAllRatingsEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(isAllRatingsCheck: event.isAllCheck));

  //   final ratingList = [...state.ratings];
  //   for (int i = 0; i < 5; i++) {
  //     ratingList[i] = ratingList[i].copyWith(isChecked: event.isAllCheck);
  //   }

  //   emit(state.copyWith(
  //       ratings: [...ratingList],
  //       isButtonDisabled: false,
  //       isClearDisabled: false,
  //       isRatingChanged: false));
  // }

  // _setOnlyMedia(SetOnlyMediaEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(
  //       onlyMedia2: event.value,
  //       isButtonDisabled: false,
  //       isClearDisabled: false));
  // }

  // _setVerifyUser(
  //     SetOnlyVerifyUserEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(
  //       onlyVerifyUser2: event.value,
  //       isButtonDisabled: false,
  //       isClearDisabled: false,
  //       isVerifyUserChanged: false));
  // }

  // _setFilter(SetFilterEvent event, Emitter<ReviewState> emit) async {
  //   emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.inProgress));
  //   emit(state.copyWith(
  //     ratings2: state.ratings,
  //     isRatingChanged: true,
  //     // isDateChanged: true,
  //     isRegionChanged: true,
  //     isCategoryChanged: true,
  //     isVerifyUserChanged: true,
  //     isReviewMediaChanged: true,
  //     selectedDate: state.selectedDate,
  //     selectedRegion: state.selectedRegion2,
  //     selectedDistrict: state.selectedDistrict2,
  //     selectedCategory: state.selectedCategory2,
  //     isSelected: [...state.isSelected2],
  //     onlyVerifyUser: state.onlyVerifyUser2,
  //     onlyMedia: state.onlyMedia2,
  //   ));
  //   List<String> categories = [];
  //   String categoriesString = '';
  //   categories.add(state.selectedCategory.id);
  //   for (int i = 0; i < state.isSelected.length; i++) {
  //     if (state.isSelected[i].isChecked) {
  //       categories.add((state.isSelected[i].id));
  //     }
  //   }
  //   categoriesString = categories.join(', ');
  //   final Either<Failure, GenericPagination<ReviewEntity>> result;
  //   var company = event.company ?? state.company;
  //   // var product = event.product ?? state.;
  //   if (state.ratings.length > 1) {
  //     List<double> ratings = [];
  //     String ratingsString;
  //     for (int i = 0; i < state.ratings.length; i++) {
  //       if (state.ratings[i].isChecked) {
  //         ratings.add(state.ratings[i].ratingGte);
  //       }
  //     }

  //     ratingsString = ratings.join(', ');
  //     result = await getReviewListUseCase.call(ReviewParams(
  //         sortingTypes: state.selectedSortType,
  //         region: state.selectedRegion.id,
  //         company: company,
  //         district: state.selectedDistrict.id,
  //         createdAtGte: state.startDate ?? '',
  //         createdAtLte: state.endDate ?? '',
  //         isVerified: state.onlyVerifyUser ? 'true' : '',
  //         media: state.onlyMedia ? 'true' : '',
  //         categories: categoriesString,
  //         ratingIn: ratingsString,
  //         shareReview: event.shareReview,
  //         startFromMyReview: event.startFromMyReview,
  //         user: event.userId));
  //   } else if (state.ratings.length == 1) {
  //     result = await getReviewListUseCase.call(ReviewParams(
  //         product: event.product ?? "",
  //         sortingTypes: state.selectedSortType,
  //         region: state.selectedRegion.id,
  //         company: company,
  //         district: state.selectedDistrict.id,
  //         createdAtGte: state.startDate ?? '',
  //         createdAtLte: state.endDate ?? '',
  //         isVerified: state.onlyVerifyUser ? 'true' : '',
  //         media: state.onlyMedia ? 'true' : '',
  //         categories: categoriesString,
  //         ratingGte: state.ratings.first.ratingGte,
  //         ratingLte: state.ratings.first.ratingLte,
  //         shareReview: event.shareReview,
  //         startFromMyReview: event.startFromMyReview,
  //         user: event.userId));
  //   } else {
  //     result = await getReviewListUseCase.call(ReviewParams(
  //         product: event.product ?? "",
  //         sortingTypes: state.selectedSortType,
  //         region: state.selectedRegion.id,
  //         company: company,
  //         district: state.selectedDistrict.id,
  //         createdAtGte: state.startDate ?? '',
  //         createdAtLte: state.endDate ?? '',
  //         isVerified: state.onlyVerifyUser ? 'true' : '',
  //         media: state.onlyMedia ? 'true' : '',
  //         categories: categoriesString,
  //         shareReview: event.shareReview,
  //         startFromMyReview: event.startFromMyReview,
  //         user: event.userId));
  //   }

  //   if (result.isRight) {
  //     emit(state.copyWith(
  //       reviewListStatus: FormzSubmissionStatus.success,
  //       reviewsList: result.right.results,
  //       reviewsNext: result.right.next,
  //       reviewsFetchMore: result.right.next != null,
  //       isFiltered: true,
  //       isButtonDisabled: true,
  //       isClearDisabled: false,
  //     ));
  //   } else {
  //     emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _removeChanges(RemoveChangesEvent event, emit) async {
  //   emit(state.copyWith(
  //     selectedRegion: const RegionEntity(),
  //     selectedRegion2: const RegionEntity(),
  //     selectedDistrict: const DistrictEntity(),
  //     selectedDistrict2: const DistrictEntity(),
  //     ratings: [
  //       const RatingEntity2(ratingGte: 1, ratingLte: 1.99, isChecked: true),
  //       const RatingEntity2(ratingGte: 2, ratingLte: 2.99, isChecked: true),
  //       const RatingEntity2(ratingGte: 3, ratingLte: 3.99, isChecked: true),
  //       const RatingEntity2(ratingGte: 4, ratingLte: 4.5, isChecked: true),
  //       const RatingEntity2(ratingGte: 5, ratingLte: 5, isChecked: true),
  //     ],
  //     ratings2: [
  //       const RatingEntity2(ratingGte: 1, ratingLte: 1.99, isChecked: false),
  //       const RatingEntity2(ratingGte: 2, ratingLte: 2.99, isChecked: false),
  //       const RatingEntity2(ratingGte: 3, ratingLte: 3.99, isChecked: false),
  //       const RatingEntity2(ratingGte: 4, ratingLte: 4.5, isChecked: false),
  //       const RatingEntity2(ratingGte: 5, ratingLte: 5, isChecked: false),
  //     ],
  //     selectedDate: -1,
  //     selectedDate2: -1,
  //     onlyMedia: false,
  //     onlyMedia2: false,
  //     onlyVerifiedUsers: false,
  //     onlyVerifyUser: false,
  //     isDateChanged: false,
  //     onlyVerifyUser2: false,
  //     selectedCategory: const ReviewCategoryEntity(),
  //     selectedCategory2: const ReviewCategoryEntity(),
  //     isButtonDisabled: false,
  //     isClearDisabled: true,
  //     allDistricts: '',
  //     allCategories: '',
  //     allRegions: '',
  //     isAllRatingsCheck: false,
  //   ));
  // }

  // _getRecentlyReviewList(event, emit) async {
  //   emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getRecentlyReviewListUseCase(null);
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         reviewListStatus: FormzSubmissionStatus.success,
  //         reviewsList: result.right.results,
  //         reviewsNext: result.right.next,
  //         reviewsFetchMore: result.right.next != null,
  //         isFiltered: false,
  //         isButtonDisabled: true));
  //   } else {
  //     emit(state.copyWith(reviewListStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _getMoreRecentlyReviewList(event, emit) async {
  //   emit(state.copyWith(
  //       reviewFetchMoreListStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getRecentlyReviewListUseCase(state.reviewsNext);
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //         reviewFetchMoreListStatus: FormzSubmissionStatus.success,
  //         reviewsList: result.right.previous == null
  //             ? result.right.results
  //             : [...state.reviewsList, ...result.right.results],
  //         reviewsFetchMore: result.right.next != null,
  //         reviewsNext: result.right.next));
  //   } else {
  //     emit(state.copyWith(
  //         reviewFetchMoreListStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // _addNewReviewLocally(AddNewReviewLocallyEvent event, emit) {
  //   emit(state.copyWith(
  //     reviewsList: [event.review, ...state.reviewsList],
  //   ));
  // }

  // _removeUserReviewsFromList(RemoveUserReviewsFromList event, emit) {
  //   List<ReviewEntity> reviewList = List.from(state.reviewsList);
  //   reviewList.removeWhere((review) => review.user.id == event.userId);
  //   emit(state.copyWith(reviewsList: reviewList));
  // }

  // FutureOr<void> _listenFilter(
  //     ListenFilterEvent event, Emitter<ReviewState> emit) {
  //   emit(state.copyWith(isFilterActivated: event.isFilterActivated));
  // }

  // _getCurrentLocation(GetCurrentLocationEvent event, emit) async {
  //   emit(state.copyWith(
  //       currentLocationStatus: FormzSubmissionStatus.inProgress));
  //   final result = await getCurrentLocationUseCase
  //       .call(GetCurrentLocationParams(long: event.long, lat: event.lat));
  //   if (result.isRight) {
  //     emit(state.copyWith(
  //       location: result.right,
  //       currentLocationStatus: FormzSubmissionStatus.success,
  //     ));
  //     event.onSuccess();
  //   } else {
  //     emit(
  //         state.copyWith(currentLocationStatus: FormzSubmissionStatus.failure));
  //   }
  // }

  // void _newReviewWebSocketChannel(
  //   NewReviewWebsocketEvent event,
  //   Emitter<ReviewState> emit,
  // ) {
  //   try {
  //     if (event.message.isNotEmpty && event.message != '{}') {
  //       late Map data = {};
  //       try {
  //         data = jsonDecode(event.message);
  //       } on Exception catch (_) {}
  //       final NewReviewWebSocketModel response =
  //           NewReviewWebSocketModel.fromJson(data);
  //       final List<String> updatedList = List.from(state.usersWroteNewReview)
  //         ..add(response.content?.user?.avatar?.original ??
  //             'https://www.pngall.com/wp-content/uploads/5/User-Profile-PNG-Clipart.png');
  //       emit(
  //         state.copyWith(
  //           usersWroteNewReview: updatedList,
  //         ),
  //       );
  //     }
  //   } on Exception catch (e, stackTrace) {
  //     debugPrint('Error decoding JSON: $e\n$stackTrace');
  //   }
  // }

  // void _cleanWroteReviewUsersList(
  //     CleanWroteReviewUsersListEvent event, Emitter<ReviewState> emit) {
  //   emit(state.copyWith(usersWroteNewReview: []));
  // }
}
