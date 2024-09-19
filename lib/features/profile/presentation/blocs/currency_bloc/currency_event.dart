part of 'currency_bloc.dart';

@immutable
sealed class CurrencyEvent {
  const CurrencyEvent();
}

class GetCurrenciesEvent extends CurrencyEvent {
  const GetCurrenciesEvent();
}

class GetMoreCurrenciesEvent extends CurrencyEvent {
  const GetMoreCurrenciesEvent();
}

class SetCurrencyEvent extends CurrencyEvent {
  const SetCurrencyEvent(this.code);
  final String code;
}
