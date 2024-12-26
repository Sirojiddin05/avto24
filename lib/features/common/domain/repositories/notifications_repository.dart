import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<Either<Failure, GenericPagination<NotificationEntity>>> getNotifications({String? next});
  Future<Either<Failure, NotificationEntity>> getNotificationDetail({required int id});
  Future<Either<Failure, void>> readAllNotifications();
  Future<Either<Failure, void>> notificationOnOff({required bool enabled});
  Future<Either<Failure, void>> registerDeviceIdAndKey(
      {required String registrationId, required String? deviceId, required String deviceType});
}
