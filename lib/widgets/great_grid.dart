import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GreatGrid extends StatelessWidget {
  final int crossAxisCount;
  final List<GridItem> items;
  final double spacing;

  const GreatGrid({
    Key? key,
    this.crossAxisCount = 2,
    required this.items,
    this.spacing = 12,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: 1,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: item.onTap,
          child: Container(
            decoration: BoxDecoration(
              color: item.backgroundColor ?? Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!, width: 1),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 48, color: item.iconColor ?? Colors.blue),
                const SizedBox(height: 12),
                Text(
                  item.label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ).animate().slideY(begin: 0.3,
            duration: 400.ms,
            delay: Duration(milliseconds: index * 50),
          ).fade(),
        );
      },
    );
  }
}

class GridItem {
  final IconData icon;
  final String label;
  final Color? backgroundColor;
  final Color? iconColor;
  final VoidCallback? onTap;

  GridItem({
    required this.icon,
    required this.label,
    this.backgroundColor,
    this.iconColor,
    this.onTap,
  });
}

class GreatGridDemo extends StatelessWidget {
  const GreatGridDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = [
      GridItem(
        icon: Icons.home,
        label: 'Home',
        backgroundColor: Colors.blue[50],
        iconColor: Colors.blue,
      ),
      GridItem(
        icon: Icons.shopping_cart,
        label: 'Shop',
        backgroundColor: Colors.green[50],
        iconColor: Colors.green,
      ),
      GridItem(
        icon: Icons.favorite,
        label: 'Favorites',
        backgroundColor: Colors.red[50],
        iconColor: Colors.red,
      ),
      GridItem(
        icon: Icons.settings,
        label: 'Settings',
        backgroundColor: Colors.grey[50],
        iconColor: Colors.grey,
      ),
      GridItem(
        icon: Icons.notifications,
        label: 'Notifications',
        backgroundColor: Colors.orange[50],
        iconColor: Colors.orange,
      ),
      GridItem(
        icon: Icons.person,
        label: 'Profile',
        backgroundColor: Colors.purple[50],
        iconColor: Colors.purple,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatGrid'),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GreatGrid(
          items: items,
          crossAxisCount: 2,
          spacing: 12,
        ),
      ),
    );
  }
}
