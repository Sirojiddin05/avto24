import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class AddOrRemoveUserReviewReactionUseCase extends UseCase<bool, AddOrRemoveUserReviewReactionParams> {
  final ReviewRepository reviewRepository = navigatorServiceLocator<ReviewRepositoryImpl>();
  @override
  Future<Either<Failure, bool>> call(AddOrRemoveUserReviewReactionParams params) async {
    return await reviewRepository.addOrRemoveUserReviewReaction(reviewId: params.id, isLiked: params.isLiked);
  }
}

class AddOrRemoveUserReviewReactionParams {
  final String id;
  final bool isLiked;

  const AddOrRemoveUserReviewReactionParams({required this.id, required this.isLiked});
}
