part of 'fuel_payment_bloc.dart';

class FuelPaymentState extends Equatable {
  final int currentRow;
  final int selectedType;
  final num litre;

  const FuelPaymentState({
    this.currentRow = 1,
    this.selectedType = 1,
    this.litre = 20,
  });

  FuelPaymentState copyWith({int? currentRow, int? selectedType, num? litre}) => FuelPaymentState(
        currentRow: currentRow ?? this.currentRow,
        selectedType: selectedType ?? this.selectedType,
        litre: litre ?? this.litre,
      );

  @override
  List<Object?> get props => [currentRow, selectedType, litre];
}
