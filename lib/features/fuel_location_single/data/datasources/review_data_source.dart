import 'package:dio/dio.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/core/network/dio_settings.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/review_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/usecases/get_review_list_usecase.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/review_sort_types_enum.dart';
import 'package:i_watt_app/service_locator.dart';

abstract class ReviewDataSource {
  Future<GenericPagination<ReviewModel>> getReviewList(
      {required ReviewParams params});
}

class ReviewDataSourceImpl extends ReviewDataSource {
  // final Dio _dio = serviceLocator<DioSettings>()
  //     .dio(baseUrl: AppConstants.BASE_URL_PROD_REVIEW);

  final Dio reviewDio;

  ReviewDataSourceImpl(this.reviewDio);

  @override
  Future<GenericPagination<ReviewModel>> getReviewList(
      {ReviewParams? params, String? next}) async {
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
      if (params.sortingTypes != ReviewSortingTypes.none &&
          !params.sortingTypes.isMine) {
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
      if (params.sortingTypes != ReviewSortingTypes.none &&
          params.sortingTypes.isMine) {
        qp.addAll({'ordering': params.sortingTypes.toApi});
        qp.addAll({"user": params.user});
      }
      if (params.startFromMyReview != null &&
          params.startFromMyReview! == true) {
        qp.addAll({'start_my_review': params.startFromMyReview});
      }
    }

    try {
      final Response response;
      if (params?.next != null) {
        response = await reviewDio.get(
          params?.next ?? '/front_office/ReviewList/',
          // options: Options(
          //     headers: {'Authorization': serviceLocator<TokenUtil>().token}),
        );
      } else {
        response = await reviewDio.get(
          // options: Options(
          //     headers: {'Authorization': serviceLocator<TokenUtil>().token}),
          params?.next ?? '/front_office/ReviewList/',
          queryParameters: qp,
        );
      }

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return GenericPagination.fromJson(response.data,
            (p0) => ReviewModel.fromJson(p0 as Map<String, dynamic>));
      } else {
        if (response.data != null) {
          return GenericPagination.fromJson(response.data,
              (p0) => ReviewModel.fromJson(p0 as Map<String, dynamic>));
        } else {
          throw ServerException(
              statusCode: response.statusCode!,
              errorMessage: response.data.toString(),
              error: '');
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
}
