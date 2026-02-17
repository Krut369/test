import 'package:flutter/material.dart';

void commonSnackBar(String message) {
  debugPrint('SnackBar: $message');
}

void showAlertDialog(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Alert'),
        content: Text(message),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}

String getCurrentDateTime() {
  return DateTime.now().toIso8601String().substring(0, 10); // YYYY-MM-DD
}

extension ScreenUtilExtension on num {
  double get verticalSpace => toDouble();
}
