import 'package:flutter/material.dart';

class ResultDialog {
  static Future<void> show(
    BuildContext context, {
    required String code,
    required String label,
  }) {
    final colors = {
      'A': const Color(0xFF2E7D32),
      'A++': const Color(0xFFE65100),
      'B': const Color(0xFFC62828),
    };

    return showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Resultado: $code'),
        content: Text('Clasificación: $label'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cerrar')),
        ],
        icon: Icon(Icons.assessment, color: colors[code], size: 48),
      ),
    );
  }
}
