import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/fuel_payment_data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_payment_repository.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_transaction_id_use_case.dart';
import 'package:dio/dio.dart';

class FuelPaymentRepositoryImpl implements FuelPaymentRepository {
  final FuelPaymentDataSource dataSource;

  const FuelPaymentRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, GenericPagination<StationColumnEntity>>> getFuelStationData(int id) async {
    try {
      final result = await dataSource.getFuelStationData(id: id);
      return Right(result);
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, String>> getTransactionId(GetTransactionIdParams params) async {
    try {
      final result = await dataSource.getTransactionId(params);
      return Right(result);
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }
}
