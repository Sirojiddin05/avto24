import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/review_sort_types_enum.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class GetReviewListUseCase implements UseCase<GenericPagination<ReviewEntity>, ReviewParams> {
  final ReviewRepository repository = navigatorServiceLocator<ReviewRepositoryImpl>();

  @override
  Future<Either<Failure, GenericPagination<ReviewEntity>>> call(ReviewParams params) async {
    return await repository.getReviewList(params: params);
  }
}

class ReviewParams {
  final String? id;
  final String? shareReview;
  final bool? startFromMyReview;
  final double rating;
  final double ratingGte;
  final double ratingLte;
  final String? ratingIn;
  final String? createdAtGte;
  final String? createdAtLte;
  final String? company;
  final String? region;
  final String? district;
  final String? product;
  final String? user;
  final String? ssoUser;
  final String? categories;
  final String? isVerified;
  final String? media;
  final int limit;
  final int offset;
  final String? next;
  final ReviewSortingTypes sortingTypes;
  final String? externalUserId;
  final String? externalUser;
  const ReviewParams(
      {this.id,
      this.externalUserId,
      this.shareReview,
      this.startFromMyReview,
      this.createdAtGte,
      this.createdAtLte,
      this.company,
      this.product,
      this.categories,
      this.isVerified,
      this.user,
      this.externalUser,
      this.ssoUser,
      this.media,
      this.district,
      this.region,
      this.rating = -1,
      this.ratingGte = -1,
      this.ratingLte = -1,
      this.ratingIn,
      this.limit = 10,
      this.offset = 10,
      this.next,
      this.sortingTypes = ReviewSortingTypes.none});
}
