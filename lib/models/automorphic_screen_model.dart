import 'dart:math';

class AutomorphicScreenModel {
  final int value;
  final int square;
  final bool isAutomorphic;

  AutomorphicScreenModel({
    required this.value,
    required this.square,
    required this.isAutomorphic,
  });

  // The logic lives here
  static AutomorphicScreenModel check(int n) {
    int sq = n * n;
    int digits = n.toString().length;
    bool isAuto = (sq % pow(10, digits).toInt()) == n;

    return AutomorphicScreenModel(
      value: n,
      square: sq,
      isAutomorphic: isAuto,
    );
  }
}