import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/add_review_success_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/static_page_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/upload_file_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/add_new_review_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_review_list_usecase.dart';

abstract class ReviewRepository {
  Future<Either<Failure, GenericPagination<ReviewEntity>>> getReviewList({required ReviewParams params});

  Future<Either<Failure, AddReviewSuccessEntity>> addNewReview({required AddReviewParams params});

  Future<Either<Failure, UploadFileEntity>> uploadFile(String filePath);
  Future<Either<Failure, StaticPageDetailEntity>> getStaticPageDetail({required String type});

  Future<Either<Failure, bool>> addOrRemoveUserReviewReaction({required String reviewId, required bool isLiked});
}
