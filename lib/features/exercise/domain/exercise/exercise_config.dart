import 'package:math_bus/features/exercise/domain/exercise/basic/operation.dart';
import 'package:math_bus/features/exercise/domain/exercise/random_operand_generator.dart';

enum DecimalUnits {
  unit('Unidade'),
  decimal('Dezena'),
  hundred('Centena');

  final String value;

  const DecimalUnits(this.value);
}

class ExerciseConfig {
  final int questionsQuantity;
  final Operation operation;
  final List<DecimalUnits> decimalOperands;
  final RandomOperandGenerator random;

  const ExerciseConfig({
    required this.questionsQuantity,
    required this.operation,
    required this.decimalOperands,
    required this.random,
  });

  List<int> getOperands() {
    if (decimalOperands.length < 2 || decimalOperands.length > 5) {
      throw ArgumentError('A quantidade de operandos deve estar entre 2 e 5.');
    }

    return decimalOperands.map((decimalUnit) {
      switch (decimalUnit) {
        case DecimalUnits.unit:
          return random.generate(1, 9, 1)[0];

        case DecimalUnits.decimal:
          return random.generate(10, 99, 1)[0];

        case DecimalUnits.hundred:
          return random.generate(100, 999, 1)[0];
      }
    }).toList();
  }
}
