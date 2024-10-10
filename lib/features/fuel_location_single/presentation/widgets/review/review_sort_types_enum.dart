enum ReviewSortingTypes {
  date('-created_at', "В хронологическом порядке"),
  highRating('-rating', "Самый высокий рейтинг"),
  lowRating('rating', "Самый низкий рейтинг"),
  mostLiked('-likes_count', "Наибольшее количество реакций"),
  leastLiked('likes_count', "Наименьшее количество реакций"),
  firstMine('mine', "Сначала мои"),

  none('none', 'none');

  bool get isRating => this == ReviewSortingTypes.highRating;
  bool get isDate => this == ReviewSortingTypes.date;
  bool get isLike => this == ReviewSortingTypes.mostLiked;
  bool get isMine => this == ReviewSortingTypes.firstMine;

  bool get isNone => this == ReviewSortingTypes.none;

  const ReviewSortingTypes(this.toApi, this.toUi);
  final String toApi;
  final String toUi;
}
