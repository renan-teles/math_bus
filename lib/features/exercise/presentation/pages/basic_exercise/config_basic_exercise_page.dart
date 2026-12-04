import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:math_bus/features/exercise/domain/exercise/random_operand_generator.dart';

import '../../../domain/exercise/exercise_config.dart';
import '../../../domain/exercise/basic/operation.dart';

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

  void _addOperand() {
    if (_decimalOperands.length >= _maxOperands) {
      return;
    }

    setState(() {
      _decimalOperands.add(DecimalUnits.unit);
    });
  }

  void _removeOperand() {
    if (_decimalOperands.length <= _minOperands) {
      return;
    }

    setState(() {
      _decimalOperands.removeLast();
    });
  }

  void _startExercise() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final config = ExerciseConfig(
      questionsQuantity: int.parse(_questionsController.text),
      operation: widget.operation,
      random: RandomOperandGenerator(random: Random()),
      decimalOperands: List.unmodifiable(_decimalOperands),
    );

    context.push('/exercises/basic', extra: config);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Configurar ${widget.operation.name}')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.settings),
                    const SizedBox(width: 8),
                    Text(
                      'Configurar exercício',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  'Defina como você deseja realizar o exercício.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                const SizedBox(height: 32),

                // Quantidade de questões
                _buildNumberField(
                  controller: _questionsController,
                  label: 'Questões',
                  hint: 'Ex.: 10',
                  validator: _validateQuestionsQuantity,
                ),

                const SizedBox(height: 32),

                /*
                //Operadores
                Row(
                  children: [
                    Icon(
                      Icons.calculate_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Operadores',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                */
                ...List.generate(
                  _decimalOperands.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildOperandField(index),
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

                const SizedBox(height: 32),

                FilledButton.icon(
                  icon: const Icon(Icons.play_arrow),
                  onPressed: _startExercise,
                  label: const Text('Iniciar Exercício'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOperandField(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${index + 1}º Operando',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 8),

        DropdownButtonFormField<DecimalUnits>(
          initialValue: _decimalOperands[index],
          decoration: const InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          items: DecimalUnits.values.map((unit) {
            return DropdownMenuItem(value: unit, child: Text(unit.value));
          }).toList(),
          onChanged: (value) {
            if (value == null) return;

            setState(() {
              _decimalOperands[index] = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildNumberField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      validator: validator,
    );
  }

  String? _validateQuestionsQuantity(String? value) {
    final quantity = int.tryParse(value ?? '');

    if (quantity == null) {
      return 'Digite um número inteiro válido.';
    }

    if (quantity < 1) {
      return 'O valor não deve ser menor que 1.';
    }

    if (quantity > 30) {
      return 'O valor não deve ser maior que 30.';
    }

    return null;
  }
}
