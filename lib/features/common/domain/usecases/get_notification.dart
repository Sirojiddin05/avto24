import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/notification_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/notifications_repository.dart';

class GetNotificationsUseCase extends UseCase<GenericPagination<NotificationEntity>, String> {
  final NotificationRepository notificationRepository;

  GetNotificationsUseCase(this.notificationRepository);

  @override
  Future<Either<Failure, GenericPagination<NotificationEntity>>> call(String? params) {
    return notificationRepository.getNotifications(next: params);
  }
}
