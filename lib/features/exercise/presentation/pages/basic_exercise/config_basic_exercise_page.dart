import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:math_bus/features/exercise/domain/exercise/basic/operation.dart';
import 'package:math_bus/features/exercise/domain/exercise/exercise_config.dart';
import 'package:math_bus/features/exercise/domain/exercise/random_operand_generator.dart';
import 'package:math_bus/features/exercise/presentation/widgets/config_exercise_form.dart';

class ConfigExercisePage extends StatefulWidget {
  final Operation operation;

  const ConfigExercisePage({super.key, required this.operation});

  @override
  State<ConfigExercisePage> createState() => _ConfigExercisePageState();
}

class _ConfigExercisePageState extends State<ConfigExercisePage> {
  final _formKey = GlobalKey<FormState>();

  final _questionsController = TextEditingController();

  final List<DecimalUnits> _decimalOperands = [
    DecimalUnits.unit,
    DecimalUnits.unit,
  ];

  static const int _minOperands = 2;
  static const int _maxOperands = 5;

  @override
  void dispose() {
    _questionsController.dispose();
    super.dispose();
  }

  // Adicionar operando
  void _addOperand() {
    if (_decimalOperands.length >= _maxOperands) return;

    setState(() {
      _decimalOperands.add(DecimalUnits.unit);
    });
  }

  // Remover operando
  void _removeOperand() {
    if (_decimalOperands.length <= _minOperands) return;

    setState(() {
      _decimalOperands.removeLast();
    });
  }

  // Iniciar exercício
  void _startExercise() {
    if (!_formKey.currentState!.validate()) return;

    final config = BasicExerciseConfig(
      questionsQuantity: int.parse(_questionsController.text),
      operation: widget.operation,
      random: RandomOperandGenerator(random: Random()),
      decimalOperands: List.unmodifiable(_decimalOperands),
    );

    context.push('/exercises/basic', extra: config);
  }

  @override
  Widget build(BuildContext context) {
    return ConfigExerciseForm(
      operationName: widget.operation.name,
      formKey: _formKey,

      onStartExercise: _startExercise,

      children: [
        // Quantidade de questões
        QuestionsField(
          label: 'Questões',
          hint: 'Ex.: 10',
          controller: _questionsController,
        ),

        const SizedBox(height: 32),

        // Seleção dos operandos
        ...List.generate(
          _decimalOperands.length,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: SelectOperandField(
              labelText: '${index + 1}º Operando',
              initialValue: _decimalOperands[index],
              onChanged: (value) {
                setState(() {
                  _decimalOperands[index] = value;
                });
              },
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Adicionar operando
        OutlinedButton.icon(
          onPressed: _decimalOperands.length < _maxOperands
              ? _addOperand
              : null,
          icon: const Icon(Icons.add),
          label: const Text('Operando'),
        ),

        const SizedBox(height: 8),

        // Remover operando
        OutlinedButton.icon(
          onPressed: _decimalOperands.length > _minOperands
              ? _removeOperand
              : null,
          icon: const Icon(Icons.remove),
          label: const Text('Operando'),
        ),
      ],
    );
  }
}
