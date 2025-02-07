import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:dio/dio.dart' as dio;
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/third_party_party_systems_auth_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/add_review_success_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/review_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/static_page_detail_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/upload_file_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/add_new_review_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_review_list_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_sort_types_enum.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

abstract class ReviewDataSource {
  Future<GenericPagination<ReviewModel>> getReviewList({required ReviewParams params});

  Future<StaticPageDetailModel> getStaticPageDetail({required String type});

  Future<AddReviewSuccessModel> addNewReview({required AddReviewParams params});

  Future<UploadFileModel> uploadMedia({required String filePath});

  Future<bool> addOrRemoveUserReviewReaction({required String reviewId, required bool isLiked});
}

class ReviewDataSourceImpl extends ReviewDataSource {
  final dio.Dio reviewDio;
  final dio.Dio _dioMediaImport;
  final dio.Dio _dioCommon;
  final ThirdPartySystemsAuthDataSource thirdPartySystemsAuthService;

  ReviewDataSourceImpl(this.reviewDio, this._dioMediaImport, this._dioCommon, this.thirdPartySystemsAuthService);

  @override
  Future<GenericPagination<ReviewModel>> getReviewList({ReviewParams? params, String? next}) async {
    Map<String, dynamic> qp = {};
    if (params != null) {
      if (params.id != null) {
        qp.addAll({'id': params.id});
      }
      if (params.externalUser != null && params.externalUser!.isNotEmpty) {
        qp.addAll({'external_user': params.externalUser});
      }
      if (params.user != null && params.user!.isNotEmpty) {
        qp.addAll({'user': params.user});
      }
      if (params.ratingIn != null && params.ratingIn!.isNotEmpty) {
        qp.addAll({'rating__in': params.ratingIn});
      }
      if (params.ratingGte > 0 && params.ratingLte > 0) {
        qp.addAll({'rating__lte': params.ratingLte});
        qp.addAll({'rating__gte': params.ratingGte});
      }
      if (params.region != null && params.region!.isNotEmpty) {
        qp.addAll({'company__region': params.region});
      }
      if (params.district != null && params.district!.isNotEmpty) {
        qp.addAll({'company__district': params.district});
      }
      if (params.createdAtGte != null && params.createdAtGte!.isNotEmpty) {
        qp.addAll({'created_at__gte': params.createdAtGte});
      }
      if (params.createdAtLte != null && params.createdAtLte!.isNotEmpty) {
        qp.addAll({'created_at__lte': params.createdAtLte});
      }
      if (params.isVerified != null && params.isVerified!.isNotEmpty) {
        qp.addAll({'is_verified': params.isVerified});
      }
      if (params.media != null && params.media!.isNotEmpty) {
        qp.addAll({'media': params.media});
      }
      if (params.categories != null && params.categories!.isNotEmpty) {
        qp.addAll({'categories': params.categories});
      }
      if (params.sortingTypes != ReviewSortingTypes.none && !params.sortingTypes.isMine) {
        qp.addAll({'ordering': params.sortingTypes.toApi});
      }
      if (params.company != null && params.company!.isNotEmpty) {
        qp.addAll({'company': params.company});
      }
      if (params.product != null && params.product!.isNotEmpty) {
        qp.addAll({'product': params.product});
      }
      if (params.shareReview != null && params.shareReview!.isNotEmpty) {
        qp.addAll({'share_review': params.shareReview});
      }
      if (params.sortingTypes != ReviewSortingTypes.none && params.sortingTypes.isMine) {
        qp.addAll({'ordering': params.sortingTypes.toApi});
        qp.addAll({"user": params.user});
      }
      if (params.startFromMyReview != null && params.startFromMyReview! == true) {
        qp.addAll({'start_my_review': params.startFromMyReview});
      }
    }

    try {
      final Response response;
      if (params?.next != null) {
        response = await reviewDio.get(
          params?.next ?? '/front_office/ReviewList/',
        );
      } else {
        response = await reviewDio.get(
          params?.next ?? '/front_office/ReviewList/',
          queryParameters: qp,
        );
      }

      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return GenericPagination.fromJson(response.data, (p0) => ReviewModel.fromJson(p0 as Map<String, dynamic>));
      } else {
        if (response.data != null) {
          return GenericPagination.fromJson(response.data, (p0) => ReviewModel.fromJson(p0 as Map<String, dynamic>));
        } else {
          throw ServerException(statusCode: response.statusCode!, errorMessage: response.data.toString(), error: '');
        }
      }
    } on DioException {
      rethrow;
    } on ServerException {
      rethrow;
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<AddReviewSuccessModel> addNewReview({required AddReviewParams params}) async {
    final commetaAccessToken = StorageRepository.getString(StorageKeys.commetaAccessToken);
    final accessToken = StorageRepository.getString(StorageKeys.accessToken);
    if (commetaAccessToken.isEmpty) {
      final result = await thirdPartySystemsAuthService.getCommetaToken(accessToken);
      if (!result) {
        throw ServerException(
          statusCode: 400,
          errorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request,
          error: '',
        );
      }
    }
    Map<String, dynamic> data = {};
    try {
      if (params.isCompany) {
        data.addAll({"company": params.id});
      }
      if (params.isProduct) {
        data.addAll({"product": params.id});
      }
      data.addAll({'comment': params.comment});
      data.addAll({'is_anonymous': params.isAnonymous});
      data.addAll({'rating': params.rating});
      if (params.mediaIdList.isNotEmpty) {
        data.addAll({'medias': params.mediaIdList});
      }

      final accessToken = '${StorageRepository.getString(StorageKeys.commetaAccessToken)}';
      final response = await reviewDio.post(
        '/front_office/ReviewCreate/',
        data: data,
        options: dio.Options(
          headers: {
            'Authorization': accessToken,
          },
        ),
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return AddReviewSuccessModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
            statusCode: response.statusCode!, errorMessage: (response.data['errors'] as List).first['error'], error: '');
      }
    } on DioException {
      rethrow;
    } on ServerException {
      rethrow;
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<UploadFileModel> uploadMedia({required String filePath}) async {
    try {
      final commetaAccessToken = StorageRepository.getString(StorageKeys.commetaAccessToken);
      final accessToken = StorageRepository.getString(StorageKeys.accessToken);
      if (commetaAccessToken.isEmpty) {
        final result = await thirdPartySystemsAuthService.getCommetaToken(accessToken);
        if (!result) {
          throw ServerException(
            statusCode: 400,
            errorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request,
            error: '',
          );
        }
      }
      var fileBody = await dio.MultipartFile.fromFile(filePath);
      final formData = dio.FormData.fromMap({"file": fileBody});
      final response = await _dioMediaImport.post(
        '/UploadFile/',
        data: formData,
        options: dio.Options(
          headers: {
            'Authorization': StorageRepository.getString(StorageKeys.commetaAccessToken),
          },
        ),
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return UploadFileModel.fromJson(response.data);
      } else {
        throw ServerException(
          statusCode: response.statusCode ?? 400,
          // errorMessage: MyFunctions.getErrorMessage(response: response.data),
          error: '',
        );
      }
    } on dio.DioException {
      rethrow;
    } on ServerException {
      rethrow;
    }
  }

  @override
  Future<StaticPageDetailModel> getStaticPageDetail({required String type}) async {
    try {
      final response = await _dioCommon.get(
        '/StaticPageDetail/$type/',
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return StaticPageDetailModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          statusCode: response.statusCode ?? 400,
          errorMessage: "server exception",
          error: '',
        );
      }
    } on DioException {
      rethrow;
    } on ServerException {
      rethrow;
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<bool> addOrRemoveUserReviewReaction({required String reviewId, required bool isLiked}) async {
    try {
      final commetaAccessToken = StorageRepository.getString(StorageKeys.commetaAccessToken);
      final accessToken = StorageRepository.getString(StorageKeys.accessToken);
      if (commetaAccessToken.isEmpty) {
        final result = await thirdPartySystemsAuthService.getCommetaToken(accessToken);
        if (!result) {
          throw ServerException(
            statusCode: 400,
            errorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request,
            error: '',
          );
        }
      }
      final response = await reviewDio.post(
        '/front_office/AddRemoveUserReviewReaction/',
        data: {"review": reviewId, "is_like": isLiked},
        options: Options(headers: {'Authorization': StorageRepository.getString(StorageKeys.commetaAccessToken)}),
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return response.data['is_like'];
      } else {
        throw ServerException(statusCode: response.statusCode!, errorMessage: response.data.toString(), error: '');
      }
    } on DioException {
      rethrow;
    } on ServerException {
      rethrow;
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }
}
