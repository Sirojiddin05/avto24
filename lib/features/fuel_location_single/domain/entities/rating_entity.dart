class RatingEntity2 {
  final double ratingGte;
  final double ratingLte;
  final bool isChecked;

  const RatingEntity2({this.ratingGte = 0, this.ratingLte = 0, this.isChecked = false});

  RatingEntity2 copyWith({
    double? ratingGte,
    double? ratingLte,
    bool? isChecked,
  }) {
    return RatingEntity2(
      ratingGte: ratingGte ?? this.ratingGte,
      ratingLte: ratingLte ?? this.ratingLte,
      isChecked: isChecked ?? this.isChecked,
    );
  }
}
