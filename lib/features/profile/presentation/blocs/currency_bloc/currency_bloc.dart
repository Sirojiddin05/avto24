import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/features/profile/domain/entities/currency_entity.dart';
import 'package:i_watt_app/features/profile/domain/entities/user_entity.dart';
import 'package:i_watt_app/features/profile/domain/usecases/get_currencies_usecase.dart';
import 'package:collection/collection.dart';
import 'package:i_watt_app/features/profile/domain/usecases/set_currency_usecase.dart';

part 'currency_event.dart';
part 'currency_state.dart';

class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  final GetCurrenciesUseCase getCurrenciesUseCase;
  final SetCurrencyUseCase setCurrencyUseCase;
  CurrencyBloc(this.getCurrenciesUseCase, this.setCurrencyUseCase) : super(const CurrencyState()) {
    on<GetCurrenciesEvent>(_getCurrenciesEvent);
    on<GetMoreCurrenciesEvent>(_getMoreCurrenciesEvent);
    on<SetCurrencyEvent>(_setCurrencyEvent);
  }

  void _getCurrenciesEvent(GetCurrenciesEvent event, Emitter<CurrencyState> emit) async {
    emit(state.copyWith(getCurrencyStatus: FormzSubmissionStatus.inProgress));
    final result = await getCurrenciesUseCase('');

    if (result.isRight) {
      final currentCurrency = getCurrentCurrency(result.right.results);
      emit(state.copyWith(
        getCurrencyStatus: FormzSubmissionStatus.success,
        currencies: result.right.results,
        currentCurrency: currentCurrency,
        next: result.right.next,
        hasMoreToFetch: result.right.next?.isNotEmpty ?? false,
      ));
    } else {
      emit(state.copyWith(
        getCurrencyStatus: FormzSubmissionStatus.failure,
        getCurrencyErrorMessage: result.left.errorMessage,
        hasMoreToFetch: false,
        next: '',
      ));
    }
  }

  void _getMoreCurrenciesEvent(GetMoreCurrenciesEvent event, Emitter<CurrencyState> emit) async {
    final result = await getCurrenciesUseCase(state.next);
    if (result.isRight) {
      CurrencyEntity? currentCurrency;
      if (state.currentCurrency.code.isEmpty) {
        currentCurrency = getCurrentCurrency(result.right.results);
      }
      emit(state.copyWith(
        currentCurrency: currentCurrency,
        currencies: [...state.currencies, ...result.right.results],
        next: result.right.next,
        hasMoreToFetch: result.right.next?.isNotEmpty ?? false,
      ));
    } else {
      emit(
        state.copyWith(
          getCurrencyErrorMessage: result.left.errorMessage,
          hasMoreToFetch: false,
          next: '',
        ),
      );
    }
  }

  void _setCurrencyEvent(SetCurrencyEvent event, Emitter<CurrencyState> emit) {
    emit(state.copyWith(currentCurrency: state.currencies.firstWhere((element) => element.code == event.code)));
  }

  CurrencyEntity? getCurrentCurrency(List<CurrencyEntity> list) {
    final currentCurrency = StorageRepository.getString(StorageKeys.currentCurrency, defValue: 'UZS');
    return list.firstWhereOrNull((element) => element.code == currentCurrency);
  }
}
