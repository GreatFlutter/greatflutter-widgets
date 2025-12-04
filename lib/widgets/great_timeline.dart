import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TimelineItem {
  final String title;
  final String description;
  final IconData icon;
  final DateTime date;

  TimelineItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.date,
  });
}

class GreatTimeline extends StatelessWidget {
  final List<TimelineItem> items;

  const GreatTimeline({Key? key, required this.items}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isLast = index == items.length - 1;

        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue,
                      ),
                      child: Icon(item.icon, color: Colors.white, size: 28),
                    ),
                    if (!isLast)
                      Container(
                        width: 2,
                        height: 60,
                        color: Colors.grey[300],
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${item.date.day}/${item.date.month}/${item.date.year}',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ).animate().slideY(begin: 0.3,
          duration: 400.ms,
          delay: Duration(milliseconds: index * 100),
        );
      },
    );
  }
}

class GreatTimelineDemo extends StatelessWidget {
  const GreatTimelineDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = [
      TimelineItem(
        title: 'Project Started',
        description: 'The project development began',
        icon: Icons.play_arrow,
        date: DateTime(2024, 1, 15),
      ),
      TimelineItem(
        title: 'Design Complete',
        description: 'All designs approved and ready for development',
        icon: Icons.palette,
        date: DateTime(2024, 2, 10),
      ),
      TimelineItem(
        title: 'Development Phase 1',
        description: 'Backend development finished',
        icon: Icons.code,
        date: DateTime(2024, 3, 20),
      ),
      TimelineItem(
        title: 'Testing Started',
        description: 'QA team began testing',
        icon: Icons.bug_report,
        date: DateTime(2024, 4, 5),
      ),
      TimelineItem(
        title: 'Launch',
        description: 'Project successfully launched',
        icon: Icons.rocket_launch,
        date: DateTime(2024, 5, 1),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatTimeline'),
        elevation: 0,
      ),
      body: GreatTimeline(items: items),
    );
  }
}
