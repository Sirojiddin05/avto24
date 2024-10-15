import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:i_watt_app/service_locator.dart';

class AddOrRemoveUserReviewReactionUseCase
    extends UseCase<bool, AddOrRemoveUserReviewReactionParams> {
  final ReviewRepository reviewRepository =
      serviceLocator<ReviewRepositoryImpl>();
  @override
  Future<Either<Failure, bool>> call(
      AddOrRemoveUserReviewReactionParams params) async {
    return await reviewRepository.addOrRemoveUserReviewReaction(
        reviewId: params.id, isLiked: params.isLiked);
  }
}

class AddOrRemoveUserReviewReactionParams {
  final String id;
  final bool isLiked;

  const AddOrRemoveUserReviewReactionParams(
      {required this.id, required this.isLiked});
}
