class AddReviewSuccessEntity {
  final String id;
  final int userReviewCount;
  final String company;
  final String product;
  final String comment;
  final num rating;
  final bool isAnonymous;

  AddReviewSuccessEntity({
    this.id = '',
    this.userReviewCount = 0,
    this.company = '',
    this.product = '',
    this.comment = '',
    this.rating = 0,
    this.isAnonymous = false,
  });
}
