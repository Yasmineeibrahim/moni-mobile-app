class Distances {
  final double front;
  final double left;
  final double right;
  final double back;
  final int range;

  const Distances({
    required this.front,
    required this.left,
    required this.right,
    required this.back,
    required this.range,
  });

  static const sample =
      Distances(front: 1.4, left: 2.2, right: 1.6, back: 2.8, range: 3);
}
