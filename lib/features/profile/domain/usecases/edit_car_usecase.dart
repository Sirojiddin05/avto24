import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/car_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/cars_repository.dart';

class EditCarUseCase implements UseCase<void, CarEntity> {
  final CarsRepository repository;
  EditCarUseCase({required this.repository});
  @override
  Future<Either<Failure, void>> call(CarEntity params) async => await repository.editCar(car: params);
}
