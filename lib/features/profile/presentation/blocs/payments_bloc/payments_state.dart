part of 'payments_bloc.dart';

class PaymentState extends Equatable {
  final FormzSubmissionStatus payWithCardStatus;
  final String payWithCardError;
  final int selectUserCardId;
  final String amount;
  final StaticPageEntity cardsOffersAndTerms;
  final FormzSubmissionStatus cardsOffersAndTermsStatus;

  const PaymentState({
    this.payWithCardError = '',
    this.payWithCardStatus = FormzSubmissionStatus.initial,
    this.cardsOffersAndTermsStatus = FormzSubmissionStatus.initial,
    this.cardsOffersAndTerms = const StaticPageEntity(),
    this.selectUserCardId = -1,
    this.amount = '',
  });

  PaymentState copyWith({
    FormzSubmissionStatus? payWithCardStatus,
    FormzSubmissionStatus? cardsOffersAndTermsStatus,
    StaticPageEntity? cardsOffersAndTerms,
    int? selectUserCardId,
    String? amount,
    String? payWithCardError,
  }) {
    return PaymentState(
      cardsOffersAndTerms: cardsOffersAndTerms ?? this.cardsOffersAndTerms,
      cardsOffersAndTermsStatus: cardsOffersAndTermsStatus ?? this.cardsOffersAndTermsStatus,
      payWithCardStatus: payWithCardStatus ?? this.payWithCardStatus,
      amount: amount ?? this.amount,
      selectUserCardId: selectUserCardId ?? this.selectUserCardId,
      payWithCardError: payWithCardError ?? this.payWithCardError,
    );
  }

  @override
  List<Object?> get props => [
        payWithCardStatus,
        selectUserCardId,
        amount,
        payWithCardError,
        cardsOffersAndTermsStatus,
        cardsOffersAndTerms,
      ];
}
