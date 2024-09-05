import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';

abstract class VendorsRepository {
  Future<Either<Failure, GenericPagination<IdNameEntity>>> getVendors(
      {required String next, required String searchPattern});
  Future<Either<Failure, IdNameEntity>> getVendorSingle({required int id});
}
