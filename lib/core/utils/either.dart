class Either<L, R> {
  final L? left;
  final R? right;

  Either._({this.left, this.right});

  factory Either.left(L value) => Either._(left: value);
  factory Either.right(R value) => Either._(right: value);

  bool get isLeft => left != null;
  bool get isRight => right != null;
}
