import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';

abstract class VendorsRepository {
  Future<Either<Failure, GenericPagination<IdNameEntity>>> getVendors(
      {required String next, required String searchPattern});
  Future<Either<Failure, IdNameEntity>> getVendorSingle({required int id});
}
