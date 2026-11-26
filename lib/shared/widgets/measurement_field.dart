import 'package:flutter/material.dart';

class MeasurementField extends StatelessWidget {
  const MeasurementField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.wholeNumber = false,
    this.isLast = false,
    this.onDone,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final bool wholeNumber;
  final bool isLast;
  final VoidCallback? onDone;

  static double? parseDecimal(String input) {
    final normalized = input.trim().replaceAll(',', '.');
    if (!RegExp(r'^(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)$').hasMatch(normalized)) {
      return null;
    }
    final value = double.tryParse(normalized);
    return value != null && value.isFinite && value > 0 ? value : null;
  }

  static int? parseAge(String input) {
    final normalized = input.trim();
    if (!RegExp(r'^[0-9]+$').hasMatch(normalized)) return null;
    final value = int.tryParse(normalized);
    return value != null && value > 0 ? value : null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(
            child: Text(label, style: const TextStyle(fontSize: 14)),
          ),
          const SizedBox(height: 4),
          Semantics(
            label: label,
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(hintText: hint),
              keyboardType: TextInputType.numberWithOptions(
                decimal: !wholeNumber,
              ),
              textInputAction: isLast
                  ? TextInputAction.done
                  : TextInputAction.next,
              onFieldSubmitted: isLast ? (_) => onDone?.call() : null,
              validator: (input) {
                final text = input ?? '';
                if (wholeNumber) {
                  return parseAge(text) == null
                      ? 'กรอกอายุเป็นจำนวนเต็มมากกว่า 0'
                      : null;
                }
                return parseDecimal(text) == null
                    ? 'กรอกตัวเลขมากกว่า 0'
                    : null;
              },
            ),
          ),
        ],
      ),
    );
  }
}
