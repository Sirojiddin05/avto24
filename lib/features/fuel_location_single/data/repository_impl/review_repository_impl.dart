import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/review_data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/static_page_detail_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/add_review_success_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/upload_file_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/add_new_review_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_review_list_usecase.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class ReviewRepositoryImpl extends ReviewRepository {
  final ReviewDataSource dataSource = navigatorServiceLocator<ReviewDataSourceImpl>();

  ReviewRepositoryImpl(ReviewDataSourceImpl reviewDataSourceImpl);

  @override
  Future<Either<Failure, GenericPagination<ReviewEntity>>> getReviewList({required ReviewParams params}) async {
    try {
      final result = await dataSource.getReviewList(params: params);
      return Right(result);
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, AddReviewSuccessEntity>> addNewReview({required AddReviewParams params}) async {
    try {
      final result = await dataSource.addNewReview(params: params);
      return Right(result);
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, StaticPageDetailModel>> getStaticPageDetail({required String type}) async {
    try {
      var result = await dataSource.getStaticPageDetail(type: type);
      return Right(result);
    } on DioException catch (_) {
      return Left(const DioFailure(errorMessage: ''));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, UploadFileEntity>> uploadFile(String filePath) async {
    try {
      final result = await dataSource.uploadMedia(filePath: filePath);
      return Right(result);
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    } on ServerException catch (error) {
      return Left(ServerFailure(errorMessage: error.errorMessage));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, bool>> addOrRemoveUserReviewReaction({required String reviewId, required bool isLiked}) async {
    try {
      final result = await dataSource.addOrRemoveUserReviewReaction(reviewId: reviewId, isLiked: isLiked);
      return Right(result);
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }
}
