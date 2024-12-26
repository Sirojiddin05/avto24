import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/entities/verify_code_params_entity.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/repositories/sign_in_repository.dart';

class VerifyPhoneNumberUseCase implements UseCase<bool, VerifyPhoneNumberParams> {
  final SignInRepository repository;
  const VerifyPhoneNumberUseCase(this.repository);
  @override
  Future<Either<Failure, bool>> call(VerifyPhoneNumberParams params) async {
    return await repository.verifyPhoneNumber(
      code: params.code,
      phone: params.phone,
      session: params.session,
      type: params.type,
    );
  }
}
