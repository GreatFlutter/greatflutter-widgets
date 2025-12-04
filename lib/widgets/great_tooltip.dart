import 'package:flutter/material.dart';

class GreatTooltip extends StatelessWidget {
  final String message;
  final Widget child;

  const GreatTooltip({
    Key? key,
    required this.message,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}

class GreatTooltipDemo extends StatelessWidget {
  const GreatTooltipDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatTooltip'),
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GreatTooltip(
                message: 'This is a favorite button',
                child: IconButton(
                  icon: const Icon(Icons.favorite_border, size: 48),
                  onPressed: () {},
                ),
              ),
              const SizedBox(height: 24),
              GreatTooltip(
                message: 'Click to share',
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                  onPressed: () {},
                ),
              ),
              const SizedBox(height: 24),
              GreatTooltip(
                message: 'Help and information',
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue[100],
                  ),
                  child: const Icon(Icons.help, color: Colors.blue, size: 32),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Hover over the buttons to see tooltips',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
