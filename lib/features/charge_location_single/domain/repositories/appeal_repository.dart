import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';

abstract class AppealRepository {
  Future<Either<Failure, GenericPagination<IdNameEntity>>> getAppeals(
      {required String next, required String stationType});

  Future<Either<Failure, void>> sendAppeal({
    required int location,
    required int appealId,
    required String appeal,
    required String stationType,
  });
}
