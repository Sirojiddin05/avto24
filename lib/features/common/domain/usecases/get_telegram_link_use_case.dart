import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/domain/repositories/about_us_repository.dart';

class GetTelegramLinkUseCase implements UseCase<String, NoParams> {
  final AboutUsRepository repository;

  GetTelegramLinkUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(NoParams params) async => await repository.getTelegramLink();
}
