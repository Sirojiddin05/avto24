import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/profile/data/models/credit_card_model.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/create_credit_card_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/static_page_entity.dart';

abstract class PaymentsRepository {
  Future<Either<Failure, GenericPagination<CreditCardModel>>> getCreditCards({String? next});
  Future<Either<Failure, CreateCreditCardEntity>> createCreditCard(
      {required String cardNumber, required String expireDate});
  Future<Either<Failure, StaticPageEntity>> getCardsOffersAndTerms();
  Future<Either<Failure, void>> confirmCreditCard({required String otp, required String cardToken});
  Future<Either<Failure, void>> deleteCreditCard({required int userCardId});
  Future<Either<Failure, void>> payWithCard({required int cardId, required String amount});
}
