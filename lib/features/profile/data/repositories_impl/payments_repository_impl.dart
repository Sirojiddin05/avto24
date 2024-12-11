import 'package:dio/dio.dart';
import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/profile/data/datasources/payments_data_source.dart';
import 'package:i_watt_app/features/profile/data/models/credit_card_model.dart';
import 'package:i_watt_app/features/profile/domain/entities/create_credit_card_entity.dart';
import 'package:i_watt_app/features/profile/domain/entities/static_page_entity.dart';
import 'package:i_watt_app/features/profile/domain/repositories/payments_repository.dart';

class PaymentRepositoryImpl extends PaymentsRepository {
  final PaymentDataSource dataSource;

  PaymentRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, void>> payWithCard({required int cardId, required String amount}) async {
    try {
      final result = await dataSource.payWithCard(cardId: cardId, amount: amount);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    }
  }

  @override
  Future<Either<Failure, GenericPagination<CreditCardModel>>> getCreditCards({String? next}) async {
    try {
      final result = await dataSource.getCreditCards(next: next);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    }
  }

  @override
  Future<Either<Failure, CreateCreditCardEntity>> createCreditCard(
      {required String cardNumber, required String expireDate}) async {
    try {
      final result = await dataSource.createCreditCard(cardNumber: cardNumber, expireDate: expireDate);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    }
  }

  @override
  Future<Either<Failure, void>> confirmCreditCard({required String otp, required String cardToken}) async {
    try {
      final result = await dataSource.confirmCreditCard(otp: otp, cardToken: cardToken);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCreditCard({required int userCardId}) async {
    try {
      final result = await dataSource.deleteCreditCard(userCardId: userCardId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    }
  }

  @override
  Future<Either<Failure, StaticPageEntity>> getCardsOffersAndTerms() async {
    try {
      final result = await dataSource.getCardsOffersAndTerms();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on DioException {
      return Left(const DioFailure(errorMessage: ''));
    }
  }
}
