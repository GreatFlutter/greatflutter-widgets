import 'package:flutter/material.dart';

/// GreatAppBar - Custom app bar with customization
class GreatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final VoidCallback? onLeadingPressed;
  final Widget? leading;
  final bool showLeading;

  const GreatAppBar({
    Key? key,
    required this.title,
    this.actions,
    this.onLeadingPressed,
    this.leading,
    this.showLeading = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      leading: showLeading
        ? leading ?? IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: onLeadingPressed ?? () => Navigator.pop(context),
          )
        : null,
      actions: actions,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class GreatAppBarDemo extends StatelessWidget {
  const GreatAppBarDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GreatAppBar(
        title: 'GreatAppBar',
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Search pressed')),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Menu pressed')),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 64, color: Colors.green),
            const SizedBox(height: 16),
            const Text('AppBar Demo', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Scroll down to see more examples'),
          ],
        ),
      ),
    );
  }
}
