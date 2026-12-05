import 'package:math_bus/features/exercise/domain/exercise/basic/operation.dart';
import 'package:math_bus/features/exercise/domain/exercise/random_operand_generator.dart';
import 'package:math_bus/features/exercise/domain/math_utils.dart';

enum DecimalUnits {
  unit('Unidade'),
  decimal('Dezena'),
  hundred('Centena');

  final String value;

  const DecimalUnits(this.value);
}

abstract class ExerciseConfig {
  final int questionsQuantity;
  final Operation operation;

  const ExerciseConfig({
    required this.questionsQuantity,
    required this.operation,
  });

  List<int> getOperands();
}

class BasicExerciseConfig extends ExerciseConfig {
  final List<DecimalUnits> decimalOperands;
  final RandomOperandGenerator random;

  const BasicExerciseConfig({
    required super.questionsQuantity,
    required super.operation,
    required this.decimalOperands,
    required this.random,
  });

  @override
  List<int> getOperands() {
    if (decimalOperands.length < 2 || decimalOperands.length > 5) {
      throw ArgumentError('A quantidade de operandos deve estar entre 2 e 5.');
    }

    return _generateOperands();
  }

  List<int> _generateOperands() {
    return decimalOperands.map((decimalUnit) {
      switch (decimalUnit) {
        case DecimalUnits.unit:
          return random.generateOne(1, 9);

        case DecimalUnits.decimal:
          return random.generateOne(10, 99);

        case DecimalUnits.hundred:
          return random.generateOne(100, 999);
      }
    }).toList();
  }
}

class DivisionExerciseConfig extends BasicExerciseConfig {
  final bool _exact;

  DivisionExerciseConfig({
    required super.questionsQuantity,
    required super.decimalOperands,
    required super.random,
    required this._exact,
    super.operation = Operation.division,
  });

  @override
  List<int> getOperands() {
    if (decimalOperands.isEmpty) {
      throw ArgumentError('A quantidade de operandos não pode ser 0.');
    }

    if (_exact) return _getExact();

    return _getRandom();
  }

  List<int> _getExact() {
    if (decimalOperands.length != 1) {
      throw ArgumentError(
        'A quantidade de operandos para a divisão exata é de 1 elemento.',
      );
    }

    final int dividend = _generateOperands()[0];
    final List<int> divisors = MathUtils.getDivisors(dividend);

    final int index = random.generateOne(0, divisors.length - 1);

    return [dividend, divisors[index]];
  }

  List<int> _getRandom() {
    if (decimalOperands.length != 2) {
      throw ArgumentError(
        'A quantidade de operandos para a divisão com valores aletatórios é de 2 elementos.',
      );
    }

    return _generateOperands();
  }
}
