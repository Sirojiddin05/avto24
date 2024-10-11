import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/static_page_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:i_watt_app/service_locator.dart';

class GetStaticPageDetailUseCase
    extends UseCase<StaticPageDetailEntity, String> {
  final ReviewRepository repository = serviceLocator<ReviewRepositoryImpl>();
  @override
  Future<Either<Failure, StaticPageDetailEntity>> call(String type) async {
    return repository.getStaticPageDetail(type: type);
  }
}
