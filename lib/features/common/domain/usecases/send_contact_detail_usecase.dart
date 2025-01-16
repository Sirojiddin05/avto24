import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/send_contact_detail_impl.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/send_contact_detail_repo.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class SendContactDetailUseCase extends UseCase<void, SendContactDetailParams> {
  final ContactRepository repository = navigatorServiceLocator<SendContactRepositoryImpl>();

  @override
  Future<Either<Failure, void>> call(SendContactDetailParams params) async {
    return await repository.sendContactDetail(
        stationId: params.stationId, action: params.action, contactType: params.contactType);
  }
}

class SendContactDetailParams {
  final int stationId;
  final String action;
  final String contactType;

  const SendContactDetailParams({required this.stationId, required this.action, required this.contactType});
}
