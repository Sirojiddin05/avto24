import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/socket_repository.dart';

class DisconnectFromSocketUseCase extends UseCase<void, NoParams> {
  final SocketRepository repository;

  DisconnectFromSocketUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.disconnectFromSocket();
  }
}
