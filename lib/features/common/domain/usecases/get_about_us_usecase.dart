import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/about_us_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/about_us_repository.dart';

class GetAboutUsUseCase implements UseCase<AboutUsEntity, NoParams> {
  final AboutUsRepository repository;

  GetAboutUsUseCase(this.repository);

  @override
  Future<Either<Failure, AboutUsEntity>> call(NoParams params) async => await repository.getAboutUs();
}
