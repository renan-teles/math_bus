import 'exercise_config.dart';
import 'basic/operation.dart';

abstract interface class Exercise {
  bool next();

  double getCorrectAnswer();
  List<int> getOperands();

  Operation getOperation();

  void setConfig(ExerciseConfig config);
}
