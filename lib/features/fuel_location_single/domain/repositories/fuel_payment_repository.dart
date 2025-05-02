import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_transaction_id_use_case.dart';

abstract class FuelPaymentRepository {
  Future<Either<Failure, GenericPagination<StationColumnEntity>>> getFuelStationData(int id);

  Future<Either<Failure, String>> getTransactionId(GetTransactionIdParams params);
}
