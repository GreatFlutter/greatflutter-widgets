import 'package:flutter/material.dart';

/// GreatAlert - Beautiful alert dialog
class GreatAlert extends StatelessWidget {
  final String title;
  final String message;
  final AlertType type;
  final List<AlertButton> buttons;
  final IconData? icon;

  const GreatAlert({
    Key? key,
    required this.title,
    required this.message,
    this.type = AlertType.info,
    this.buttons = const [],
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getBackgroundColor().withOpacity(0.2),
                ),
                child: Icon(
                  icon,
                  color: _getBackgroundColor(),
                  size: 32,
                ),
              ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: buttons.isEmpty
                ? [
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ]
                : buttons.map((button) => Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: button.isDestructive ? Colors.red : null,
                      ),
                      onPressed: () {
                        button.onPressed?.call();
                        Navigator.pop(context);
                      },
                      child: Text(button.label),
                    ),
                  )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    return switch (type) {
      AlertType.success => Colors.green,
      AlertType.error => Colors.red,
      AlertType.warning => Colors.orange,
      AlertType.info => Colors.blue,
    };
  }
}

enum AlertType { success, error, warning, info }

class AlertButton {
  final String label;
  final VoidCallback? onPressed;
  final bool isDestructive;

  AlertButton({
    required this.label,
    this.onPressed,
    this.isDestructive = false,
  });
}

class GreatAlertDemo extends StatelessWidget {
  const GreatAlertDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GreatAlert(
      title: 'Alert Example',
      message: 'This is a demo alert dialog showcasing the GreatAlert widget.',
      type: AlertType.info,
      icon: Icons.info_outline,
      buttons: [
        AlertButton(label: 'Cancel'),
        AlertButton(
          label: 'OK',
          onPressed: () => print('OK pressed'),
        ),
      ],
    );
  }
}
