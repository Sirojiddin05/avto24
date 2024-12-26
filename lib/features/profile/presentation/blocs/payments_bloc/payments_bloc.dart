import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/static_page_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/get_cards_offers_and_terms_use_case.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/pay_with_card_params.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/pay_with_card_usecase.dart';

part 'payments_event.dart';
part 'payments_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PayWithCardUseCase payWithCardUseCase;
  final GetCardsOffersAndTermsUseCase getCardsOffersAndTermsUseCase;

  PaymentBloc(
    this.payWithCardUseCase,
    this.getCardsOffersAndTermsUseCase,
  ) : super(const PaymentState()) {
    on<PayWithCard>((event, emit) async {
      emit(state.copyWith(payWithCardStatus: FormzSubmissionStatus.inProgress));
      final result = await payWithCardUseCase.call(
        PayWithCardParams(
          cardId: state.selectUserCardId,
          amount: event.amount ?? state.amount,
        ),
      );
      if (result.isRight) {
        emit(state.copyWith(payWithCardStatus: FormzSubmissionStatus.success));
      } else {
        emit(
          state.copyWith(
            payWithCardStatus: FormzSubmissionStatus.failure,
            payWithCardError: result.left.errorMessage,
          ),
        );
      }
    });
    on<GetCardsOffersAndTermsEvent>((event, emit) async {
      emit(state.copyWith(cardsOffersAndTermsStatus: FormzSubmissionStatus.inProgress));
      final result = await getCardsOffersAndTermsUseCase.call(NoParams());
      if (result.isRight) {
        emit(state.copyWith(
          cardsOffersAndTermsStatus: FormzSubmissionStatus.success,
          cardsOffersAndTerms: result.right,
        ));
      } else {
        emit(
          state.copyWith(cardsOffersAndTermsStatus: FormzSubmissionStatus.failure),
        );
      }
    });
    on<SavePaymentSumEvent>((event, emit) {
      emit(state.copyWith(amount: event.amount));
    });
    on<SelectUserCardEvent>((event, emit) {
      emit(state.copyWith(selectUserCardId: event.id));
    });
    on<InitializeSelectedUserCardEvent>((event, emit) {
      if (state.selectUserCardId == -1) {
        emit(state.copyWith(selectUserCardId: event.id));
      }
    });
  }
}
