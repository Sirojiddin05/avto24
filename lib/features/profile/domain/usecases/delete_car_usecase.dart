import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/cars_repository.dart';

class DeleteCarUseCase implements UseCase<void, int> {
  final CarsRepository repository;
  DeleteCarUseCase(this.repository);
  @override
  Future<Either<Failure, void>> call(int params) async => await repository.deleteCar(id: params);
}
