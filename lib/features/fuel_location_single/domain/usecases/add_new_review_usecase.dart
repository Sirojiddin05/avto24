import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/add_review_success_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:i_watt_app/service_locator.dart';

class AddNewReviewUseCase
    implements UseCase<AddReviewSuccessEntity, AddReviewParams> {
  final ReviewRepository repository = serviceLocator<ReviewRepositoryImpl>();

  @override
  Future<Either<Failure, AddReviewSuccessEntity>> call(
      AddReviewParams params) async {
    return await repository.addNewReview(params: params);
  }
}

class AddReviewParams {
  final String id;
  final String comment;
  final int rating;
  final bool isAnonymous;
  final bool isCompany;
  final bool isProduct;
  final List<String> mediaIdList;

  AddReviewParams({
    required this.id,
    required this.comment,
    required this.rating,
    required this.isCompany,
    required this.isProduct,
    required this.mediaIdList,
    this.isAnonymous = false,
  });
}
