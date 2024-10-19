import 'package:dio/dio.dart';
import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/data/datasources/data_source.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/fuel_repository.dart';
import 'package:i_watt_app/service_locator.dart';

class FuelRepositoryImpl extends FuelRepository {
  final FuelDataSource dataSource = serviceLocator<FuelDataSourceImpl>();

  FuelRepositoryImpl(FuelDataSourceImpl fuelDataSourceImpl);

  @override
  Future<Either<Failure, MapStationDetailEntity>> getFuelSingle(
      {required int id, required double long, required double lat}) async {
    try {
      final result =
          await dataSource.getFuelSingle(id: id, lat: lat, long: long);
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
  Future<Either<Failure, void>> sendSave(
      {required int id, required bool isSaved}) async {
    try {
      final result = await dataSource.sendSave(id: id, isSaved: isSaved);
      return Right('result');
    } on DioException {
      return Left(DioFailure(errorMessage: ''));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, void>> sendFuelPrice({
    required int id,
    required List<Map<String, dynamic>> fuels,
  }) async {
    try {
      final result = await dataSource.sendFuelPrice(id: id, fuels: fuels);
      return Right('result');
    } on DioException {
      return Left(DioFailure(errorMessage: ''));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }
}
