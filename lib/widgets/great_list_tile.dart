import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GreatListTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? leading;
  final IconData? trailing;
  final VoidCallback? onTap;
  final Color? backgroundColor;

  const GreatListTile({
    Key? key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: leading != null ? Icon(leading) : null,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: subtitle != null ? Text(subtitle!) : null,
        trailing: trailing != null ? Icon(trailing, color: Colors.grey) : null,
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class GreatListTileDemo extends StatelessWidget {
  const GreatListTileDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatListTile'),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 8,
        itemBuilder: (context, index) {
          return GreatListTile(
            leading: Icons.person,
            title: 'Item ${index + 1}',
            subtitle: 'Subtitle for item ${index + 1}',
            trailing: Icons.arrow_forward,
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Item ${index + 1} tapped')),
            ),
            backgroundColor: index.isEven ? Colors.blue[50] : Colors.white,
          ).animate().slideY(begin: 0.3,
            duration: 400.ms,
            delay: Duration(milliseconds: index * 50),
          );
        },
      ),
    );
  }
}
