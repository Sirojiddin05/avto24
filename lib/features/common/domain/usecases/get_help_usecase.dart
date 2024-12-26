import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/help_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/about_us_repository.dart';

class GetHelpUseCase implements UseCase<HelpEntity, NoParams> {
  final AboutUsRepository repository;

  GetHelpUseCase(this.repository);

  @override
  Future<Either<Failure, HelpEntity>> call(NoParams params) async => await repository.getHelp();
}
