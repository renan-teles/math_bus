import 'package:math_bus/features/exercise/domain/exercise/answer_validator.dart';
import 'package:math_bus/features/exercise/domain/exercise/basic/basic_expression_formatter.dart';
import 'package:math_bus/features/exercise/domain/exercise/basic/basic_operation_exercise.dart';
import 'package:math_bus/features/exercise/domain/exercise/exercise_config.dart';

class BasicExerciseService {
  BasicOperationExercise _exercise;
  final AnswerValidator _answerValidator;
  final BasicExpressionFormatter _expressionFormatter;

  BasicExerciseService({
    required this._exercise,
    required this._answerValidator,
    required this._expressionFormatter,
  });

  void setExercise(BasicOperationExercise exercise) {
    _exercise = exercise;
  }

  void setConfig(ExerciseConfig config) {
    _exercise.setConfig(config);
  }

  bool next() {
    return _exercise.next();
  }

  String getFormattedExpression() {
    return _expressionFormatter.format(_exercise);
  }

  bool checkAnswer(double userAnswer) {
    return _answerValidator.isCorrect(_exercise, userAnswer);
  }
}
