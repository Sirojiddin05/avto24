import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/static_page_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/review_repository.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class GetStaticPageDetailUseCase extends UseCase<StaticPageDetailEntity, String> {
  final ReviewRepository repository = navigatorServiceLocator<ReviewRepositoryImpl>();
  @override
  Future<Either<Failure, StaticPageDetailEntity>> call(String type) async {
    return repository.getStaticPageDetail(type: type);
  }
}
