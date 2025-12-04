import 'package:flutter/material.dart';

class GreatSnackbarContent extends StatelessWidget {
  final String message;
  final String type; // 'success', 'error', 'warning', 'info'
  final IconData? icon;

  const GreatSnackbarContent({
    Key? key,
    required this.message,
    required this.type,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = {
      'success': Colors.green,
      'error': Colors.red,
      'warning': Colors.orange,
      'info': Colors.blue,
    };

    final icons = {
      'success': Icons.check_circle,
      'error': Icons.error,
      'warning': Icons.warning,
      'info': Icons.info,
    };

    final color = colors[type] ?? Colors.blue;
    final iconData = icon ?? icons[type] ?? Icons.info;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(iconData, color: Colors.white, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GreatSnackbarDemo extends StatefulWidget {
  const GreatSnackbarDemo({Key? key}) : super(key: key);

  @override
  State<GreatSnackbarDemo> createState() => _GreatSnackbarDemoState();
}

class _GreatSnackbarDemoState extends State<GreatSnackbarDemo> {
  void _showSnackbar(String type, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: GreatSnackbarContent(message: message, type: type),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatSnackbar'),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => _showSnackbar('success', '✓ Success! Operation completed.'),
              child: const Text('Success'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => _showSnackbar('error', '✕ Error! Something went wrong.'),
              child: const Text('Error'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () => _showSnackbar('warning', '⚠ Warning! Please check.'),
              child: const Text('Warning'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () => _showSnackbar('info', 'ⓘ Info! This is informational.'),
              child: const Text('Info'),
            ),
          ],
        ),
      ),
    );
  }
}
