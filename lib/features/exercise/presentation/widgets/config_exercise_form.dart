import 'package:flutter/material.dart';
import 'package:math_bus/features/exercise/domain/exercise/exercise_config.dart';

class StartExerciseButton extends StatelessWidget {
  final VoidCallback onPressed;

  const StartExerciseButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      icon: const Icon(Icons.play_arrow),
      onPressed: onPressed,
      label: const Text('Iniciar Exercício'),
    );
  }
}

class QuestionsField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;

  const QuestionsField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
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
      validator: _validate,
    );
  }

  String? _validate(String? value) {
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

class SelectOperandField extends StatelessWidget {
  final String labelText;
  final DecimalUnits initialValue;
  final ValueChanged<DecimalUnits> onChanged;

  const SelectOperandField({
    super.key,
    required this.labelText,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          labelText,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 8),

        DropdownButtonFormField<DecimalUnits>(
          initialValue: initialValue,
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
            onChanged(value);
          },
        ),
      ],
    );
  }
}

class ConfigExerciseForm extends StatelessWidget {
  final String operationName;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;
  final VoidCallback onStartExercise;

  const ConfigExerciseForm({
    super.key,
    required this.operationName,
    required this.formKey,
    required this.children,
    required this.onStartExercise,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Configurar $operationName')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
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

                ...children,

                const SizedBox(height: 32),

                StartExerciseButton(onPressed: onStartExercise),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
