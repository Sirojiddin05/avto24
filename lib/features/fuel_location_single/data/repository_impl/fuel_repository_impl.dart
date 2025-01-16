import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_repository.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class FuelLocationSingleRepositoryImpl extends FuelLocationRepository {
  final FuelDataSource dataSource = navigatorServiceLocator<FuelLocationSingleDataSourceImpl>();

  FuelLocationSingleRepositoryImpl(FuelLocationSingleDataSourceImpl fuelDataSourceImpl);

  @override
  Future<Either<Failure, FuelLocationSingleEntity>> getFuelSingle({
    required int id,
  }) async {
    try {
      final result = await dataSource.getFuelSingle(id: id);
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
  Future<Either<Failure, void>> sendSave({required int id, required bool isSaved}) async {
    try {
      final result = await dataSource.sendSave(id: id, isSaved: isSaved);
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
  Future<Either<Failure, void>> sendFuelPrice({
    required int id,
    required List<Map<String, dynamic>> fuels,
  }) async {
    try {
      final result = await dataSource.sendFuelPrice(id: id, fuels: fuels);
      return Right('result');
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, List<ChangedFuelDataEntity>>> getChangedFuels(String id) async =>
      Right(await dataSource.getChangedFuels(id));

  @override
  Future<Either<Failure, void>> sendOpenClosedStatus({required int id, required bool isOpen}) async {
    try {
      final result = await dataSource.sendOpenClosedStatus(id: id, isOpen: isOpen);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }
}
