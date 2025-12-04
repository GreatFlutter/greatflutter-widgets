import 'package:flutter/material.dart';

class GreatTabBar extends StatefulWidget {
  const GreatTabBar({Key? key}) : super(key: key);

  @override
  State<GreatTabBar> createState() => _GreatTabBarState();
}

class _GreatTabBarState extends State<GreatTabBar> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatTabBar'),
        elevation: 0,
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.favorite), text: 'Favorites'),
              Tab(icon: Icon(Icons.settings), text: 'Settings'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTabContent('Home', Colors.blue),
                _buildTabContent('Favorites', Colors.red),
                _buildTabContent('Settings', Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(String title, Color color) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.tab, size: 64, color: color),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class GreatTabBarDemo extends StatelessWidget {
  const GreatTabBarDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const GreatTabBar();
  }
}
