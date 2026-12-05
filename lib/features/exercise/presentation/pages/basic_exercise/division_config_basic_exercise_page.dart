import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:math_bus/features/exercise/domain/exercise/basic/operation.dart';
import 'package:math_bus/features/exercise/domain/exercise/exercise_config.dart';

import 'package:math_bus/features/exercise/domain/exercise/random_operand_generator.dart';
import 'package:math_bus/features/exercise/presentation/widgets/config_exercise_form.dart';

class DivisionConfigExercisePage extends StatefulWidget {
  final Operation operation = Operation.division;

  const DivisionConfigExercisePage({super.key});

  @override
  State<DivisionConfigExercisePage> createState() =>
      _DivisionConfigExercisePageState();
}

class _DivisionConfigExercisePageState
    extends State<DivisionConfigExercisePage> {
  final _formKey = GlobalKey<FormState>();

  final _questionsController = TextEditingController();

  final List<DecimalUnits> _decimalOperands = [
    DecimalUnits.unit,
    DecimalUnits.unit,
  ];

  DecimalUnits _exactDecimalOperand = DecimalUnits.unit;

  bool isExactDivision = true;

  @override
  void dispose() {
    _questionsController.dispose();
    super.dispose();
  }

  void _startExercise() {
    if (!_formKey.currentState!.validate()) return;

    final config = DivisionExerciseConfig(
      questionsQuantity: int.parse(_questionsController.text),
      random: RandomOperandGenerator(random: Random()),
      decimalOperands: List.unmodifiable(
        isExactDivision ? [_exactDecimalOperand] : _decimalOperands,
      ),
      exact: isExactDivision,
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
        // Divisão exata
        SwitchListTile(
          title: const Text('Divisão exata'),
          value: isExactDivision,
          activeThumbColor: const Color(0xFF42A5F5),
          contentPadding: EdgeInsets.zero,
          onChanged: (value) {
            setState(() {
              isExactDivision = value;
            });
          },
        ),

        const SizedBox(height: 32),

        // Quantidade de questões
        QuestionsField(
          controller: _questionsController,
          label: 'Questões',
          hint: 'Ex.: 10',
        ),

        const SizedBox(height: 32),

        // Operandos da divisão não exata
        if (!isExactDivision)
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

        // Operando da divisão exata
        if (isExactDivision)
          SelectOperandField(
            labelText: 'Dividendo',
            initialValue: _exactDecimalOperand,
            onChanged: (value) {
              setState(() {
                _exactDecimalOperand = value;
              });
            },
          ),
      ],
    );
  }
}
