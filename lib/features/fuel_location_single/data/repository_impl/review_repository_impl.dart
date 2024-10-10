import 'package:dio/dio.dart';
import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/fuel_location_single/data/datasources/review_data_source.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/usecases/get_review_list_usecase.dart';
import 'package:i_watt_app/service_locator.dart';

class ReviewRepositoryImpl extends ReviewRepository {
  final ReviewDataSource dataSource = serviceLocator<ReviewDataSourceImpl>();

  ReviewRepositoryImpl(ReviewDataSourceImpl reviewDataSourceImpl);

  @override
  Future<Either<Failure, GenericPagination<ReviewEntity>>> getReviewList(
      {required ReviewParams params}) async {
    try {
      final result = await dataSource.getReviewList(params: params);
      return Right(result);
    } on DioException {
      return Left(DioFailure(errorMessage: ''));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }
}
