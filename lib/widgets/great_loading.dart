import 'package:flutter/material.dart';

/// GreatLoading - Beautiful loading indicators
class GreatLoading extends StatefulWidget {
  final LoadingType type;
  final double size;
  final Color? color;
  final String? label;

  const GreatLoading({
    Key? key,
    this.type = LoadingType.spinner,
    this.size = 48,
    this.color,
    this.label,
  }) : super(key: key);

  @override
  State<GreatLoading> createState() => _GreatLoadingState();
}

enum LoadingType { spinner, dots, pulse, skeleton }

class _GreatLoadingState extends State<GreatLoading> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Colors.blue;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: widget.size,
          height: widget.size,
          child: switch (widget.type) {
            LoadingType.spinner => CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(color),
            ),
            LoadingType.dots => _DotsLoader(color: color),
            LoadingType.pulse => _PulseLoader(color: color, animation: _controller),
            LoadingType.skeleton => _SkeletonLoader(),
          },
        ),
        if (widget.label != null) ...[
          const SizedBox(height: 12),
          Text(
            widget.label!,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}

class _DotsLoader extends StatefulWidget {
  final Color color;

  const _DotsLoader({required this.color});

  @override
  State<_DotsLoader> createState() => __DotsLoaderState();
}

class __DotsLoaderState extends State<_DotsLoader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _AnimatedDot(
            color: widget.color,
            animation: Tween<double>(begin: 0.3, end: 1.0).animate(
              CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.33)),
            ),
          ),
          const SizedBox(width: 6),
          _AnimatedDot(
            color: widget.color,
            animation: Tween<double>(begin: 0.3, end: 1.0).animate(
              CurvedAnimation(parent: _controller, curve: const Interval(0.33, 0.66)),
            ),
          ),
          const SizedBox(width: 6),
          _AnimatedDot(
            color: widget.color,
            animation: Tween<double>(begin: 0.3, end: 1.0).animate(
              CurvedAnimation(parent: _controller, curve: const Interval(0.66, 1.0)),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedDot extends AnimatedWidget {
  final Color color;

  const _AnimatedDot({
    required Animation<double> animation,
    required this.color,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(animation.value),
      ),
    );
  }
}

class _PulseLoader extends AnimatedWidget {
  final Color color;

  const _PulseLoader({
    required Animation<double> animation,
    required this.color,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 60 * animation.value,
          height: 60 * animation.value,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity((1 - animation.value) * 0.3),
          ),
        ),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}

class _SkeletonLoader extends StatefulWidget {
  @override
  State<_SkeletonLoader> createState() => __SkeletonLoaderState();
}

class __SkeletonLoaderState extends State<_SkeletonLoader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: 100,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.grey[300]!.withOpacity(
                      0.5 + (0.5 * (_controller.value * 2 - 1).abs()),
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class GreatLoadingDemo extends StatelessWidget {
  const GreatLoadingDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatLoading'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Loading Types',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _LoadingSection(
              title: 'Spinner',
              child: const GreatLoading(
                type: LoadingType.spinner,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 24),
            _LoadingSection(
              title: 'Dots',
              child: const GreatLoading(
                type: LoadingType.dots,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 24),
            _LoadingSection(
              title: 'Pulse',
              child: const GreatLoading(
                type: LoadingType.pulse,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 24),
            _LoadingSection(
              title: 'Skeleton',
              child: const GreatLoading(
                type: LoadingType.skeleton,
              ),
            ),
            const SizedBox(height: 24),
            _LoadingSection(
              title: 'With Label',
              child: const GreatLoading(
                type: LoadingType.spinner,
                label: 'Loading data...',
                color: Colors.purple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _LoadingSection({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 12),
        Center(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: child,
          ),
        ),
      ],
    );
  }
}
