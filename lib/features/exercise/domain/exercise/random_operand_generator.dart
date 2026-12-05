import 'dart:math';

class RandomOperandGenerator {
  static final int minOperand = -1000;
  static final int maxOperand = 1000;

  final Random _random;

  RandomOperandGenerator({required this._random});

  int generateOne(int min, max) {
    _validateMinAndMax(min, max);
    return min + _random.nextInt(max - min + 1);
  }

  List<int> generateList(int min, int max, int quantity) {
    _validateMinAndMax(min, max);

    final operands = <int>[];
    for (var i = 0; i < quantity; i++) {
      operands.add(min + _random.nextInt(max - min + 1));
    }

    return operands;
  }

  void _validateMinAndMax(int min, int max) {
    if (min > max) {
      throw ArgumentError(
        'O valor mínimo não pode ser maior que o valor máximo.',
      );
    }

    if (min == max) {
      throw ArgumentError('O valor mínimo não pode ser igual ao valor máximo.');
    }

    if (min < minOperand || max < minOperand) {
      throw ArgumentError(
        'O valores mínimo e máximo não devem ser menores que $minOperand.',
      );
    }

    if (min > maxOperand || max > maxOperand) {
      throw ArgumentError(
        'Os valores minimo e máximo não devem ser maiores que $maxOperand.',
      );
    }
  }
}
