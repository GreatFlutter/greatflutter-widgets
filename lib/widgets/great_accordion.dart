import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GreatAccordion extends StatefulWidget {
  final String title;
  final Widget child;
  final IconData? icon;

  const GreatAccordion({
    Key? key,
    required this.title,
    required this.child,
    this.icon,
  }) : super(key: key);

  @override
  State<GreatAccordion> createState() => _GreatAccordionState();
}

class _GreatAccordionState extends State<GreatAccordion> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          ListTile(
            leading: widget.icon != null ? Icon(widget.icon) : null,
            title: Text(
              widget.title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            trailing: AnimatedRotation(
              turns: _isExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 300),
              child: const Icon(Icons.expand_more),
            ),
            onTap: () => setState(() => _isExpanded = !_isExpanded),
          ),
          if (_isExpanded)
            Padding(
              padding: const EdgeInsets.all(16),
              child: widget.child,
            ).animate().fadeIn(duration: 300.ms),
        ],
      ),
    );
  }
}

class GreatAccordionDemo extends StatelessWidget {
  const GreatAccordionDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatAccordion'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GreatAccordion(
            title: 'What is Flutter?',
            icon: Icons.flutter_dash,
            child: const Text(
              'Flutter is a UI toolkit from Google for building fast, beautiful, natively compiled applications.',
            ),
          ).animate().slideY(begin: 0.3, duration: 400.ms),
          GreatAccordion(
            title: 'How does it work?',
            icon: Icons.info,
            child: const Text(
              'Flutter compiles to native code and uses Dart as its programming language for cross-platform development.',
            ),
          ).animate().slideY(begin: 0.3, duration: 400.ms, delay: 100.ms),
          GreatAccordion(
            title: 'What can I build?',
            icon: Icons.build,
            child: const Text(
              'You can build iOS, Android, Web, Desktop, and Embedded applications with a single codebase.',
            ),
          ).animate().slideY(begin: 0.3, duration: 400.ms, delay: 200.ms),
          GreatAccordion(
            title: 'Is it free?',
            icon: Icons.monetization_on,
            child: const Text(
              'Yes! Flutter is completely free and open-source under the BSD license.',
            ),
          ).animate().slideY(begin: 0.3, duration: 400.ms, delay: 300.ms),
        ],
      ),
    );
  }
}
