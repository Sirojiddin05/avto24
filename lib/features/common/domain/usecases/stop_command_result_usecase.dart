import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/command_result_message.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/socket_repository.dart';

class StopCommandResultStreamUseCase implements StreamUseCase<CommandResultMessageEntity, NoParams> {
  final SocketRepository repository;
  StopCommandResultStreamUseCase(this.repository);
  @override
  Stream<CommandResultMessageEntity> call(NoParams params) async* {
    yield* repository.stopCommandResult();
  }
}
