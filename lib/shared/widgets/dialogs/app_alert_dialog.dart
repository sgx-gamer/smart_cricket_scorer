import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

enum AlertDialogType { info, success, warning, error }

/// Reusable single-action alert dialog for success/error/info/warning
/// messages, per Dialog Components spec.
class AppAlertDialog extends StatelessWidget {
  final String title;
  final String message;
  final AlertDialogType type;
  final String buttonLabel;

  const AppAlertDialog({
    super.key,
    required this.title,
    required this.message,
    this.type = AlertDialogType.info,
    this.buttonLabel = 'OK',
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    AlertDialogType type = AlertDialogType.info,
    String buttonLabel = 'OK',
  }) {
    return showDialog(
      context: context,
      builder: (_) => AppAlertDialog(
        title: title,
        message: message,
        type: type,
        buttonLabel: buttonLabel,
      ),
    );
  }

  IconData get _icon {
    switch (type) {
      case AlertDialogType.success:
        return Icons.check_circle;
      case AlertDialogType.warning:
        return Icons.warning_amber_rounded;
      case AlertDialogType.error:
        return Icons.error;
      case AlertDialogType.info:
        return Icons.info;
    }
  }

  Color get _color {
    switch (type) {
      case AlertDialogType.success:
        return AppColors.success;
      case AlertDialogType.warning:
        return AppColors.warning;
      case AlertDialogType.error:
        return AppColors.error;
      case AlertDialogType.info:
        return AppColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Icon(_icon, color: _color, size: 32),
      title: Text(title, textAlign: TextAlign.center),
      content: Text(message, textAlign: TextAlign.center),
      actions: [
        Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(buttonLabel),
          ),
        ),
      ],
    );
  }
}
