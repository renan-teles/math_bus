import 'package:math_bus/features/exercise/domain/exercise/exercise.dart';
import 'package:math_bus/features/exercise/domain/exercise/exercise_config.dart';
import 'package:math_bus/features/exercise/domain/exercise/basic/operation.dart';
import 'package:math_bus/features/exercise/domain/exercise/basic/operation_calculator.dart';

class BasicOperationExercise implements Exercise {
  double _correctAnswer = 0;
  List<int> _operands = [];

  final OperationCalculator _calculator;

  ExerciseConfig? _config;

  BasicOperationExercise({required this._calculator});

  @override
  void setConfig(ExerciseConfig config) {
    final int quantity = config.questionsQuantity;
    if (quantity < 1 || quantity > 30) {
      throw ArgumentError('Quantidade de questões inválida.');
    }

    _config = config;
  }

  @override
  bool next() {
    try {
      _validateConfig();

      final operands = _config!.getOperands();
      final correctAnswer = _calculator.calculate(operands, _config!.operation);

      _operands = List.unmodifiable(operands);
      _correctAnswer = correctAnswer;

      return true;
    } on ArgumentError {
      return false;
    }
  }

  @override
  double getCorrectAnswer() => _correctAnswer;

  @override
  List<int> getOperands() => _operands;

  @override
  Operation getOperation() {
    _validateConfig();
    return _config!.operation;
  }

  void _validateConfig() {
    if (_config == null) {
      throw ArgumentError('Configuração de exercício não definida.');
    }
  }
}
