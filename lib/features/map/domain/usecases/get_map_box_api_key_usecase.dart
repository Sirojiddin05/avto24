import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/map/domain/repositories/map_repository.dart';

class GetMapBoxApiKeyUseCase implements UseCase<String, NoParams> {
  final MapRepository repo;
  const GetMapBoxApiKeyUseCase(this.repo);

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return await repo.getMapBoxApiKey();
  }
}
