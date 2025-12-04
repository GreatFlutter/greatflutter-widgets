import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GreatCarousel extends StatefulWidget {
  final List<String> items;
  final double height;
  final Color? backgroundColor;

  const GreatCarousel({
    Key? key,
    required this.items,
    this.height = 200,
    this.backgroundColor,
  }) : super(key: key);

  @override
  State<GreatCarousel> createState() => _GreatCarouselState();
}

class _GreatCarouselState extends State<GreatCarousel> {
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.backgroundColor ?? Colors.blue[100],
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: NetworkImage(widget.items[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Item ${index + 1}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ).animate().scale(duration: 400.ms);
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.items.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentIndex == index ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentIndex == index ? Colors.blue : Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class GreatCarouselDemo extends StatelessWidget {
  const GreatCarouselDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = [
      'https://via.placeholder.com/400x200/FF6B6B/FFFFFF?text=Item+1',
      'https://via.placeholder.com/400x200/4ECDC4/FFFFFF?text=Item+2',
      'https://via.placeholder.com/400x200/45B7D1/FFFFFF?text=Item+3',
      'https://via.placeholder.com/400x200/FFA502/FFFFFF?text=Item+4',
      'https://via.placeholder.com/400x200/95E1D3/FFFFFF?text=Item+5',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatCarousel'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Image Carousel',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GreatCarousel(items: items),
          ],
        ),
      ),
    );
  }
}
