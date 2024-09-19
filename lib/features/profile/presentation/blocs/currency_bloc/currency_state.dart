part of 'currency_bloc.dart';

class CurrencyState extends Equatable {
  const CurrencyState({
    this.getCurrencyStatus = FormzSubmissionStatus.initial,
    this.changeCurrencyStatus = FormzSubmissionStatus.initial,
    this.getCurrencyErrorMessage = '',
    this.updateCurrencyErrorMessage = '',
    this.next = '',
    this.currencies = const [],
    this.user = const UserEntity(),
    this.hasMoreToFetch = false,
    this.currentCurrency = const CurrencyEntity(),
  });

  final FormzSubmissionStatus getCurrencyStatus;
  final FormzSubmissionStatus changeCurrencyStatus;
  final String getCurrencyErrorMessage;
  final String updateCurrencyErrorMessage;
  final List<CurrencyEntity> currencies;
  final String next;
  final UserEntity user;
  final bool hasMoreToFetch;
  final CurrencyEntity currentCurrency;

  CurrencyState copyWith({
    FormzSubmissionStatus? getCurrencyStatus,
    FormzSubmissionStatus? changeCurrencyStatus,
    String? getCurrencyErrorMessage,
    String? updateCurrencyErrorMessage,
    String? next,
    List<CurrencyEntity>? currencies,
    UserEntity? user,
    bool? hasMoreToFetch,
    CurrencyEntity? currentCurrency,
  }) {
    return CurrencyState(
      getCurrencyStatus: getCurrencyStatus ?? this.getCurrencyStatus,
      changeCurrencyStatus: changeCurrencyStatus ?? this.changeCurrencyStatus,
      getCurrencyErrorMessage: getCurrencyErrorMessage ?? this.getCurrencyErrorMessage,
      updateCurrencyErrorMessage: updateCurrencyErrorMessage ?? this.updateCurrencyErrorMessage,
      currencies: currencies ?? this.currencies,
      user: user ?? this.user,
      next: next ?? this.next,
      hasMoreToFetch: hasMoreToFetch ?? this.hasMoreToFetch,
      currentCurrency: currentCurrency ?? this.currentCurrency,
    );
  }

  @override
  List<Object> get props => [
        getCurrencyStatus,
        changeCurrencyStatus,
        getCurrencyErrorMessage,
        updateCurrencyErrorMessage,
        currencies,
        user,
        next,
        hasMoreToFetch,
        currentCurrency,
      ];
}
