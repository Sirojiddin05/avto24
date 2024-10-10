part of 'review_bloc.dart';

class ReviewState extends Equatable {
  final FormzSubmissionStatus reviewListStatus;
  final FormzSubmissionStatus reviewFetchMoreListStatus;
  final FormzSubmissionStatus reviewLikesFetchMoreListStatus;

  final FormzSubmissionStatus deleteReviewStatus;
  final FormzSubmissionStatus getReasonState;
  final FormzSubmissionStatus addNewReviewStatus;
  final FormzSubmissionStatus checkReviewStatus;

  final FormzSubmissionStatus updateReviewStatus;
  final FormzSubmissionStatus onLikeReviewStatus;

  final List<ReviewEntity> reviewsList;
  // final List<CheckTextEntity> checkTextList;

  // final List<ReasonsEntity> reasonsList;
  final String? reviewsNext;
  final String? reviewsLikesNext;

  final FormzSubmissionStatus regionStatus;
  final FormzSubmissionStatus districtStatus;
  final FormzSubmissionStatus categoryStatus;
  final FormzSubmissionStatus facilityStatus;
  final FormzSubmissionStatus regionFetchMoreStatus;
  final FormzSubmissionStatus districtFetchMoreStatus;
  final FormzSubmissionStatus categoryFetchMoreStatus;

  final FormzSubmissionStatus reviewLikesStatus;

  final FormzSubmissionStatus getMediaState;
  // final RegionEntity selectedRegion;
  // final RegionEntity selectedRegion2;
  // final ReviewCategoryEntity selectedCategory;
  // final ReviewCategoryEntity selectedCategory2;
  // final List<RegionEntity> regions;
  // final List<ReviewCategoryEntity> categories;
  // final List<FuturesEntity> futures;

  // final List<ReviewLikeEntity> reviewLikes;
  // final DistrictEntity selectedDistrict;
  // final DistrictEntity selectedDistrict2;
  // final List<DistrictEntity> district;
  final String? regionNext;
  final String? categoryNext;
  final String? districtNext;
  final bool regionFetchMore;
  final bool districtFetchMore;
  final bool reviewsFetchMore;
  final bool reviewsLikesFetchMore;

  final bool categoryFetchMore;
  final Map<int, String> sortTypes;
  final int selectedDate;
  final int selectedDate2;
  final String? startDate;
  final String? endDate;
  final String? startDate2;
  final String? endDate2;
  final int? startRating;
  final int? endRating;
  final int? rating;
  final bool isAllRatingsCheck;
  final List<RatingEntity2> ratings;
  final List<RatingEntity2> ratings2;
  final bool isRatingChanged;
  final bool isDateChanged;
  final bool isRegionChanged;
  final bool isDistrictChanged;
  final bool isCategoryChanged;
  final bool isVerifyUserChanged;
  final bool isReviewMediaChanged;
  final bool? onlyVerifiedUsers;
  final bool? reviewsWithMedia;
  final List<MediaEntityLocal> mediaEntities;
  // final List<AddressSearchEntity> addressSearch;
  // final List<ChildCategoryEntity2> isSelected;
  // final List<ChildCategoryEntity2> isSelected2;
  final bool isAllCategoryCheck;
  final bool onlyMedia;
  final bool onlyMedia2;
  final bool onlyVerifyUser;
  final bool onlyVerifyUser2;
  final bool isFiltered;
  final ReviewSortingTypes selectedSortType;
  final bool isButtonDisabled;
  final bool isClearDisabled;
  final String company;
  final String allRegions;
  final String allDistricts;
  final String allCategories;
  final bool isFilterActivated;
  final FormzSubmissionStatus currentLocationStatus;
  // final CurrentLocationEntity location;
  final FormzSubmissionStatus addressSearchStatus;
  final List<String> usersWroteNewReview;
  final int reviewCount;
  final String companyImagePath;

  const ReviewState({
    this.reviewListStatus = FormzSubmissionStatus.initial,
    this.reviewFetchMoreListStatus = FormzSubmissionStatus.initial,
    this.reviewLikesFetchMoreListStatus = FormzSubmissionStatus.initial,
    this.currentLocationStatus = FormzSubmissionStatus.initial,
    this.addressSearchStatus = FormzSubmissionStatus.initial,
    this.reviewsList = const [],
    // this.checkTextList = const [],
    this.reviewsNext,
    this.reviewsLikesNext,
    this.company = '',
    this.regionStatus = FormzSubmissionStatus.initial,
    this.districtStatus = FormzSubmissionStatus.initial,
    this.categoryStatus = FormzSubmissionStatus.initial,
    this.facilityStatus = FormzSubmissionStatus.initial,
    this.reviewLikesStatus = FormzSubmissionStatus.initial,
    this.deleteReviewStatus = FormzSubmissionStatus.initial,
    this.getReasonState = FormzSubmissionStatus.initial,
    this.addNewReviewStatus = FormzSubmissionStatus.initial,
    this.checkReviewStatus = FormzSubmissionStatus.initial,
    this.updateReviewStatus = FormzSubmissionStatus.initial,
    this.onLikeReviewStatus = FormzSubmissionStatus.initial,
    this.getMediaState = FormzSubmissionStatus.initial,
    this.regionFetchMoreStatus = FormzSubmissionStatus.initial,
    this.districtFetchMoreStatus = FormzSubmissionStatus.initial,
    this.categoryFetchMoreStatus = FormzSubmissionStatus.initial,
    // this.reasonsList = const [],
    // this.selectedRegion = const RegionEntity(),
    // this.location = const CurrentLocationEntity(),
    // this.selectedRegion2 = const RegionEntity(),
    // this.selectedCategory = const ReviewCategoryEntity(),
    // this.selectedCategory2 = const ReviewCategoryEntity(),
    // this.regions = const [],
    // this.addressSearch = const [],
    // this.categories = const [],
    // this.futures = const [],
    // this.reviewLikes = const [],
    // this.selectedDistrict = const DistrictEntity(),
    // this.selectedDistrict2 = const DistrictEntity(),
    // this.district = const [],
    this.districtNext,
    this.regionNext,
    this.categoryNext,
    this.regionFetchMore = false,
    this.districtFetchMore = false,
    this.reviewsFetchMore = false,
    this.reviewsLikesFetchMore = false,
    this.categoryFetchMore = false,
    this.isAllRatingsCheck = false,
    this.isFilterActivated = false,
    this.sortTypes = const {},
    this.selectedDate = -1,
    this.selectedDate2 = -1,
    this.startDate,
    this.endDate,
    this.startDate2,
    this.endDate2,
    this.startRating,
    this.endRating,
    this.rating,
    this.ratings = const [
      RatingEntity2(ratingGte: 1, ratingLte: 1.99, isChecked: true),
      RatingEntity2(ratingGte: 2, ratingLte: 2.99, isChecked: true),
      RatingEntity2(ratingGte: 3, ratingLte: 3.99, isChecked: true),
      RatingEntity2(ratingGte: 4, ratingLte: 4.5, isChecked: true),
      RatingEntity2(ratingGte: 5, ratingLte: 5, isChecked: true),
    ],
    this.ratings2 = const [
      RatingEntity2(ratingGte: 1, ratingLte: 1.99, isChecked: false),
      RatingEntity2(ratingGte: 2, ratingLte: 2.99, isChecked: false),
      RatingEntity2(ratingGte: 3, ratingLte: 3.99, isChecked: false),
      RatingEntity2(ratingGte: 4, ratingLte: 4.5, isChecked: false),
      RatingEntity2(ratingGte: 5, ratingLte: 5, isChecked: false),
    ],
    this.isRatingChanged = false,
    this.isDateChanged = false,
    this.isRegionChanged = false,
    this.isDistrictChanged = false,
    this.isCategoryChanged = false,
    this.isVerifyUserChanged = false,
    this.isReviewMediaChanged = false,
    this.onlyVerifiedUsers,
    this.reviewsWithMedia,
    this.mediaEntities = const [],
    // this.isSelected = const [],
    // this.isSelected2 = const [],
    this.isAllCategoryCheck = false,
    this.onlyMedia = false,
    this.onlyMedia2 = false,
    this.onlyVerifyUser = false,
    this.onlyVerifyUser2 = false,
    this.isFiltered = false,
    this.selectedSortType = ReviewSortingTypes.date,
    this.isButtonDisabled = true,
    this.isClearDisabled = true,
    this.allCategories = '',
    this.allDistricts = '',
    this.allRegions = '',
    this.usersWroteNewReview = const [],
    this.reviewCount = 0,
    this.companyImagePath = '',
  });

  ReviewState copyWith({
    FormzSubmissionStatus? reviewListStatus,
    FormzSubmissionStatus? reviewFetchMoreListStatus,
    FormzSubmissionStatus? reviewLikesFetchMoreListStatus,
    List<ReviewEntity>? reviewsList,
    // List<CheckTextEntity>? checkTextList,
    String? reviewsNext,
    String? reviewsLikesNext,
    FormzSubmissionStatus? regionStatus,
    FormzSubmissionStatus? currentLocationStatus,
    FormzSubmissionStatus? districtStatus,
    FormzSubmissionStatus? categoryStatus,
    FormzSubmissionStatus? facilityStatus,
    FormzSubmissionStatus? reviewLikesStatus,
    FormzSubmissionStatus? deleteReviewStatus,
    FormzSubmissionStatus? addressSearchStatus,
    FormzSubmissionStatus? getReasonState,
    FormzSubmissionStatus? addNewReviewStatus,
    FormzSubmissionStatus? checkReviewStatus,
    FormzSubmissionStatus? getMediaState,
    FormzSubmissionStatus? updateReviewStatus,
    FormzSubmissionStatus? onLikeReviewStatus,
    // List<ReasonsEntity>? reasonsList,
    // RegionEntity? selectedRegion,
    // RegionEntity? selectedRegion2,
    // List<RegionEntity>? regions,
    // List<ReviewCategoryEntity>? categories,
    // List<FuturesEntity>? futures,
    // List<ReviewLikeEntity>? reviewLikes,
    // DistrictEntity? selectedDistrict,
    // DistrictEntity? selectedDistrict2,
    // ReviewCategoryEntity? selectedCategory,
    // ReviewCategoryEntity? selectedCategory2,
    // CurrentLocationEntity? location,
    // List<DistrictEntity>? district,
    String? regionNext,
    String? categoryNext,
    String? districtNext,
    bool? regionFetchMore,
    bool? districtFetchMore,
    bool? reviewsFetchMore,
    bool? reviewsLikesFetchMore,
    bool? categoryFetchMore,
    bool? isFilterActivated,
    Map<int, String>? sortTypes,
    int? selectedDate,
    int? selectedDate2,
    String? startDate,
    String? startDate2,
    String? company,
    String? endDate,
    String? endDate2,
    int? startRating,
    int? endRating,
    int? rating,
    bool? isAllRatingsCheck,
    List<RatingEntity2>? ratings,
    // List<AddressSearchEntity>? addressSearch,
    List<RatingEntity2>? ratings2,
    bool? isRatingChanged,
    bool? isDateChanged,
    bool? isRegionChanged,
    bool? isDistrictChanged,
    bool? isCategoryChanged,
    bool? isVerifyUserChanged,
    bool? isReviewMediaChanged,
    bool? onlyVerifiedUsers,
    bool? reviewsWithMedia,
    List<MediaEntityLocal>? mediaEntities,
    // List<ChildCategoryEntity2>? isSelected,
    // List<ChildCategoryEntity2>? isSelected2,
    bool? isAllCategoryCheck,
    bool? onlyMedia,
    bool? onlyMedia2,
    bool? onlyVerifyUser,
    bool? onlyVerifyUser2,
    bool? isFiltered,
    ReviewSortingTypes? selectedSortType,
    bool? isButtonDisabled,
    bool? isClearDisabled,
    String? allRegions,
    String? allDistricts,
    String? allCategories,
    List<String>? usersWroteNewReview,
    int? reviewCount,
    FormzSubmissionStatus? regionFetchMoreStatus,
    FormzSubmissionStatus? districtFetchMoreStatus,
    FormzSubmissionStatus? categoryFetchMoreStatus,
    String? companyImagePath,
  }) {
    return ReviewState(
        reviewListStatus: reviewListStatus ?? this.reviewListStatus,
        reviewFetchMoreListStatus:
            reviewFetchMoreListStatus ?? this.reviewFetchMoreListStatus,
        reviewLikesFetchMoreListStatus: reviewLikesFetchMoreListStatus ??
            this.reviewLikesFetchMoreListStatus,
        reviewsList: reviewsList ?? this.reviewsList,
        // checkTextList: checkTextList ?? this.checkTextList,
        reviewsNext: reviewsNext ?? this.reviewsNext,
        reviewsLikesNext: reviewsLikesNext ?? this.reviewsLikesNext,
        regionStatus: regionStatus ?? this.regionStatus,
        districtStatus: districtStatus ?? this.districtStatus,
        categoryStatus: categoryStatus ?? this.categoryStatus,
        facilityStatus: facilityStatus ?? this.facilityStatus,
        reviewLikesStatus: reviewLikesStatus ?? this.reviewLikesStatus,
        // selectedRegion: selectedRegion ?? this.selectedRegion,
        // selectedRegion2: selectedRegion2 ?? this.selectedRegion2,
        deleteReviewStatus: deleteReviewStatus ?? this.deleteReviewStatus,
        updateReviewStatus: updateReviewStatus ?? this.updateReviewStatus,
        onLikeReviewStatus: onLikeReviewStatus ?? this.onLikeReviewStatus,
        getReasonState: getReasonState ?? this.getReasonState,
        isFilterActivated: isFilterActivated ?? this.isFilterActivated,
        addNewReviewStatus: addNewReviewStatus ?? this.addNewReviewStatus,
        checkReviewStatus: checkReviewStatus ?? this.checkReviewStatus,
        // reasonsList: reasonsList ?? this.reasonsList,
        // regions: regions ?? this.regions,
        // categories: categories ?? this.categories,
        // futures: futures ?? this.futures,
        // reviewLikes: reviewLikes ?? this.reviewLikes,
        // selectedDistrict: selectedDistrict ?? this.selectedDistrict,
        // selectedDistrict2: selectedDistrict2 ?? this.selectedDistrict2,
        // district: district ?? this.district,
        regionNext: regionNext ?? this.regionNext,
        categoryNext: categoryNext ?? this.categoryNext,
        districtNext: districtNext ?? this.districtNext,
        regionFetchMore: regionFetchMore ?? this.regionFetchMore,
        districtFetchMore: districtFetchMore ?? this.districtFetchMore,
        reviewsFetchMore: reviewsFetchMore ?? this.reviewsFetchMore,
        reviewsLikesFetchMore:
            reviewsLikesFetchMore ?? this.reviewsLikesFetchMore,
        categoryFetchMore: categoryFetchMore ?? this.categoryFetchMore,
        // selectedCategory: selectedCategory ?? this.selectedCategory,
        // selectedCategory2: selectedCategory2 ?? this.selectedCategory2,
        sortTypes: sortTypes ?? this.sortTypes,
        selectedDate: selectedDate ?? this.selectedDate,
        selectedDate2: selectedDate2 ?? this.selectedDate2,
        startDate: startDate ?? this.startDate,
        startDate2: startDate2 ?? this.startDate2,
        endDate: endDate ?? this.endDate,
        endDate2: endDate2 ?? this.endDate2,
        startRating: startRating ?? this.startRating,
        endRating: endRating ?? this.endRating,
        rating: rating ?? this.rating,
        ratings: ratings ?? this.ratings,
        ratings2: ratings2 ?? this.ratings2,
        isRatingChanged: isRatingChanged ?? this.isRatingChanged,
        isDateChanged: isDateChanged ?? this.isDateChanged,
        isRegionChanged: isRegionChanged ?? this.isRegionChanged,
        isDistrictChanged: isDistrictChanged ?? this.isDistrictChanged,
        isCategoryChanged: isCategoryChanged ?? this.isCategoryChanged,
        isVerifyUserChanged: isVerifyUserChanged ?? this.isVerifyUserChanged,
        isReviewMediaChanged: isReviewMediaChanged ?? this.isReviewMediaChanged,
        onlyVerifiedUsers: onlyVerifiedUsers ?? this.onlyVerifiedUsers,
        reviewsWithMedia: reviewsWithMedia ?? this.reviewsWithMedia,
        mediaEntities: mediaEntities ?? this.mediaEntities,
        // isSelected: isSelected ?? this.isSelected,
        // isSelected2: isSelected2 ?? this.isSelected2,
        isAllCategoryCheck: isAllCategoryCheck ?? this.isAllCategoryCheck,
        onlyVerifyUser: onlyVerifyUser ?? this.onlyVerifyUser,
        onlyVerifyUser2: onlyVerifyUser2 ?? this.onlyVerifyUser2,
        onlyMedia: onlyMedia ?? this.onlyMedia,
        onlyMedia2: onlyMedia2 ?? this.onlyMedia2,
        isFiltered: isFiltered ?? this.isFiltered,
        selectedSortType: selectedSortType ?? this.selectedSortType,
        isButtonDisabled: isButtonDisabled ?? this.isButtonDisabled,
        isClearDisabled: isClearDisabled ?? this.isClearDisabled,
        company: company ?? this.company,
        isAllRatingsCheck: isAllRatingsCheck ?? this.isAllRatingsCheck,
        allRegions: allRegions ?? this.allRegions,
        allCategories: allCategories ?? this.allCategories,
        allDistricts: allDistricts ?? this.allDistricts,
        getMediaState: getMediaState ?? this.getMediaState,
        // location: location ?? this.location,
        currentLocationStatus:
            currentLocationStatus ?? this.currentLocationStatus,
        addressSearchStatus: addressSearchStatus ?? this.addressSearchStatus,
        // addressSearch: addressSearch ?? this.addressSearch,
        usersWroteNewReview: usersWroteNewReview ?? this.usersWroteNewReview,
        reviewCount: reviewCount ?? this.reviewCount,
        regionFetchMoreStatus:
            regionFetchMoreStatus ?? this.regionFetchMoreStatus,
        districtFetchMoreStatus:
            districtFetchMoreStatus ?? this.districtFetchMoreStatus,
        categoryFetchMoreStatus:
            categoryFetchMoreStatus ?? this.categoryFetchMoreStatus,
        companyImagePath: companyImagePath ?? this.companyImagePath);
  }

  @override
  List<Object?> get props => [
        reviewListStatus,
        reviewFetchMoreListStatus,
        reviewLikesFetchMoreListStatus,
        reviewsList,
        // checkTextList,
        reviewsNext,
        regionStatus,
        districtStatus,
        categoryStatus,
        facilityStatus,
        reviewLikesStatus,
        // selectedRegion,
        // selectedRegion2,
        // regions,
        isFilterActivated,
        // categories,
        // reviewLikes,
        // selectedDistrict,
        // selectedDistrict2,
        // district,
        regionNext,
        categoryNext,
        districtNext,
        regionFetchMore,
        districtFetchMore,
        reviewsFetchMore,
        categoryFetchMore,
        // selectedCategory,
        // selectedCategory2,
        sortTypes,
        selectedDate,
        selectedDate2,
        startDate,
        startDate2,
        endDate,
        endDate2,
        startRating,
        endRating,
        rating,
        ratings,
        ratings2,
        isRatingChanged,
        isDateChanged,
        isRegionChanged,
        isDistrictChanged,
        isCategoryChanged,
        isVerifyUserChanged,
        isReviewMediaChanged,
        onlyVerifiedUsers,
        reviewsWithMedia,
        deleteReviewStatus,
        getReasonState,
        addNewReviewStatus,
        checkReviewStatus,
        // reasonsList,
        mediaEntities,
        reviewsWithMedia,
        // isSelected,
        // isSelected2,
        isAllCategoryCheck,
        onlyVerifyUser,
        onlyVerifyUser2,
        onlyMedia,
        onlyMedia2,
        isFiltered,
        selectedSortType,
        isButtonDisabled,
        isClearDisabled,
        company,
        isAllRatingsCheck,
        allRegions,
        allDistricts,
        allCategories,
        updateReviewStatus,
        onLikeReviewStatus,
        getMediaState,
        currentLocationStatus,
        addressSearchStatus,
        // location,
        // addressSearch,
        reviewsLikesNext,
        reviewsLikesFetchMore,
        // futures,
        usersWroteNewReview,
        reviewCount,
        // futures,
        reviewLikesFetchMoreListStatus,
        // reviewLikes,
        regionFetchMoreStatus,
        districtFetchMoreStatus,
        categoryFetchMoreStatus,
        companyImagePath,
      ];
}
