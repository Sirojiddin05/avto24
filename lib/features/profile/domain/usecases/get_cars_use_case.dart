import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/car_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/cars_repository.dart';

class GetCarsUseCase implements UseCase<GenericPagination<CarEntity>, NoParams> {
  final CarsRepository repository;
  GetCarsUseCase(this.repository);
  @override
  Future<Either<Failure, GenericPagination<CarEntity>>> call(NoParams params) async => await repository.getCars();
}
