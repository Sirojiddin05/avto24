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

class DetermineCurrencyEvent extends CurrencyEvent {
  const DetermineCurrencyEvent(this.lat, this.long);

  final double lat;
  final double long;
}
