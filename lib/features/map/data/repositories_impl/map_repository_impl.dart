import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/map/data/datasource/map_local_data_source.dart';
import 'package:avto_24_navigator_package/features/map/data/datasource/map_remote_data_source.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_fuel_locations_from_local_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_locations_from_local_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_map_fuel_locations_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class MapRepositoryImpl implements MapRepository {
  final MapRemoteDataSource _remoteDataSource;
  final MapLocalDataSource _localDataSource;
  const MapRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<Failure, List<ChargeLocationEntity>>> getChargeLocationsFromRemote(
      GetLocationParamEntity params) async {
    try {
      final result = await _remoteDataSource.getChargeLocationsList(params);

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

  @override
  Future<Either<Failure, void>> saveChargeLocations(List<ChargeLocationEntity> locations) async {
    try {
      final result = await _localDataSource.saveChargeLocationList(locations);
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ChargeLocationEntity>>> getChargeLocationsFromLocal(
      GetChargeLocationsFromLocalSourceParams params) async {
    try {
      final result = await _localDataSource.getMapChargeLocations(params);
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ChargeLocationEntity>>> getCreatedChargeLocations() async {
    try {
      final result = await _remoteDataSource.getCreatedChargeLocations();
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

  @override
  Future<Either<Failure, List<int>>> getDeletedChargeLocations() async {
    try {
      final result = await _remoteDataSource.getDeletedChargeLocations();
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

  @override
  Future<Either<Failure, List<ChargeLocationEntity>>> getUpdatedChargeLocations() async {
    try {
      final result = await _remoteDataSource.getUpdatedChargeLocations();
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

  @override
  Future<Either<Failure, void>> deleteChargeLocations(List<int> locationIds) async {
    try {
      final result = await _localDataSource.deleteChargeLocations(locationIds: locationIds);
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

  @override
  Future<Either<Failure, bool>> checkIfLocationsDbUpdated(String lastUpdate) async {
    try {
      final result = await _remoteDataSource.checkIfChargeLocationDbUpdated(lastUpdate);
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

  @override
  Future<Either<Failure, List<FuelLocationEntity>>> getFuelLocationsFromRemote(GetFuelLocationsParams params) async {
    try {
      final result = await _remoteDataSource.getFuelLocationsList(params);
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

  @override
  Future<Either<Failure, List<FuelLocationEntity>>> getFuelLocationsFromLocal(
      GetFuelLocationsFromLocalParams params) async {
    try {
      final result = await _localDataSource.getMapFuelLocations(params);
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

  @override
  Future<Either<Failure, void>> saveFuelLocations(List<FuelLocationEntity> locations) async {
    try {
      final result = await _localDataSource.saveFuelLocationList(locations);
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
