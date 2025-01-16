import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/send_contact_detail_datasource.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/send_contact_detail_repo.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_repository.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class SendContactRepositoryImpl extends ContactRepository {
  final SendContactDetailDataSource dataSource = navigatorServiceLocator<SendContactSourceImpl>();

  SendContactRepositoryImpl(SendContactSourceImpl sendContactDataSourceImpl);

  @override
  Future<Either<Failure, void>> sendContactDetail(
      {required int stationId, required String action, required String contactType}) async {
    try {
      final result = await dataSource.sendContactDetail(stationId: stationId, action: action, contactType: contactType);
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
