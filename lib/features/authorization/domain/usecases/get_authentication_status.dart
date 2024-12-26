import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/enums/authentication_status.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/repositories/authentication_repository.dart';

class GetAuthenticationStatusUseCase implements StreamUseCase<AuthenticationStatus, NoParams> {
  final AuthenticationRepository repository;
  GetAuthenticationStatusUseCase(this.repository);
  @override
  Stream<AuthenticationStatus> call(NoParams params) => repository.authenticationStatusStream();
}
