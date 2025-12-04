import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

/// Glass depth presets for different blur intensities
enum GlassDepth {
  /// Minimal blur effect - subtle glass appearance
  low,

  /// Balanced blur effect - standard glass appearance (default)
  medium,

  /// Strong blur effect - pronounced glass appearance
  high,
}

/// A premium glassmorphism container with frosted blur, translucent layers, and soft highlights.
///
/// [GlassContainer] provides a beautiful frosted glass effect using BackdropFilter
/// with customizable blur, opacity, borders, and depth levels. Perfect for modern
/// UI designs with iOS-style glassmorphism.
///
/// Example usage:
/// ```dart
/// GlassContainer(
///   borderRadius: BorderRadius.circular(20),
///   child: Padding(
///     padding: const EdgeInsets.all(16),
///     child: Text("Hello Glass!"),
///   ),
/// )
/// ```
class GlassContainer extends StatelessWidget {
  /// The content to display inside the glass container
  final Widget? child;

  /// Blur intensity (sigma value for ImageFilter.blur)
  /// If null, will use the value from [depth] preset
  final double? blur;

  /// Background opacity (0.0 to 1.0)
  /// If null, will use the value from [depth] preset
  final double? opacity;

  /// Border radius for the container
  final BorderRadius borderRadius;

  /// Tint color applied to the glass background
  /// Defaults to white in light mode, darker in dark mode
  final Color? tint;

  /// Whether to animate the container on mount
  final bool animate;

  /// Depth preset that determines blur and opacity
  final GlassDepth depth;

  /// Border width (0.0 to disable border)
  final double borderWidth;

  /// Border color
  /// If null, uses a subtle white border in light mode, darker in dark mode
  final Color? borderColor;

  /// Padding inside the container
  final EdgeInsets padding;

  /// Margin outside the container
  final EdgeInsets margin;

  /// Custom background color override
  /// If provided, this will be used instead of the tint-based background
  final Color? backgroundColor;

  const GlassContainer({
    super.key,
    this.child,
    this.blur,
    this.opacity,
    this.borderRadius = BorderRadius.zero,
    this.tint,
    this.animate = true,
    this.depth = GlassDepth.medium,
    this.borderWidth = 1.0,
    this.borderColor,
    this.padding = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    // Get blur and opacity from depth preset if not explicitly provided
    final effectiveBlur = blur ?? _getBlurForDepth(depth);
    final effectiveOpacity = opacity ?? _getOpacityForDepth(depth, isDark);

    // Determine tint color
    final effectiveTint =
        backgroundColor ??
        tint ??
        (isDark ? Colors.black.withOpacity(0.3) : Colors.white);

    // Determine border color
    final effectiveBorderColor =
        borderColor ??
        (isDark
            ? Colors.white.withOpacity(0.1)
            : Colors.white.withOpacity(0.3));

    Widget container = Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: borderWidth > 0
            ? Border.all(color: effectiveBorderColor, width: borderWidth)
            : null,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: effectiveBlur,
            sigmaY: effectiveBlur,
          ),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: effectiveTint.withOpacity(effectiveOpacity),
              borderRadius: borderRadius,
            ),
            child: child,
          ),
        ),
      ),
    );

    // Apply animation if enabled
    if (animate) {
      container = container
          .animate()
          .fadeIn(duration: 400.ms, curve: Curves.easeOut)
          .scale(
            begin: const Offset(0.95, 0.95),
            end: const Offset(1.0, 1.0),
            duration: 400.ms,
            curve: Curves.easeOut,
          );
    }

    return container;
  }

  /// Get blur value for depth preset
  double _getBlurForDepth(GlassDepth depth) {
    return switch (depth) {
      GlassDepth.low => 10.0,
      GlassDepth.medium => 20.0,
      GlassDepth.high => 30.0,
    };
  }

  /// Get opacity value for depth preset and theme
  double _getOpacityForDepth(GlassDepth depth, bool isDark) {
    if (isDark) {
      return switch (depth) {
        GlassDepth.low => 0.15,
        GlassDepth.medium => 0.25,
        GlassDepth.high => 0.35,
      };
    } else {
      return switch (depth) {
        GlassDepth.low => 0.1,
        GlassDepth.medium => 0.15,
        GlassDepth.high => 0.25,
      };
    }
  }
}

// ============================================================================
// DEMO SCREEN
// ============================================================================

class GreatGlassContainerDemo extends StatefulWidget {
  const GreatGlassContainerDemo({super.key});

  @override
  State<GreatGlassContainerDemo> createState() =>
      _GreatGlassContainerDemoState();
}

class _GreatGlassContainerDemoState extends State<GreatGlassContainerDemo> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Theme(
      data: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      child: Scaffold(
        backgroundColor: isDark
            ? const Color(0xFF0A0A0A)
            : const Color(0xFFF0F0F0),
        appBar: AppBar(
          title: Text(
            'Glass Container',
            style: GoogleFonts.manrope(fontWeight: FontWeight.w600),
          ),
          backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
              tooltip: 'Toggle theme',
            ),
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      const Color(0xFF1A1A2E),
                      const Color(0xFF16213E),
                      const Color(0xFF0F3460),
                    ]
                  : [
                      const Color(0xFF667EEA),
                      const Color(0xFF764BA2),
                      const Color(0xFFF093FB),
                    ],
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSection(
                  'Depth Levels',
                  'Different blur and opacity presets',
                  [
                    _buildDepthCard(
                      'Low Depth',
                      'Subtle glass effect',
                      GlassDepth.low,
                      Icons.blur_circular,
                    ),
                    const SizedBox(height: 12),
                    _buildDepthCard(
                      'Medium Depth',
                      'Balanced glass effect (default)',
                      GlassDepth.medium,
                      Icons.blur_on,
                    ),
                    const SizedBox(height: 12),
                    _buildDepthCard(
                      'High Depth',
                      'Strong glass effect',
                      GlassDepth.high,
                      Icons.filter_vintage,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSection(
                  'Use Cases',
                  'Common applications for glass containers',
                  [
                    _buildUseCaseCard(),
                    const SizedBox(height: 12),
                    _buildBottomNavExample(),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSection(
                  'Custom Configurations',
                  'Fine-tune blur, opacity, and colors',
                  [
                    _buildCustomCard(
                      'Custom Blur',
                      'High blur with low opacity',
                      blur: 35.0,
                      opacity: 0.1,
                    ),
                    const SizedBox(height: 12),
                    _buildCustomCard(
                      'Custom Tint',
                      'Colored glass effect',
                      tint: const Color(0xFF6366F1).withOpacity(0.3),
                      blur: 25.0,
                    ),
                    const SizedBox(height: 12),
                    _buildCustomCard(
                      'No Border',
                      'Clean glass without border',
                      borderWidth: 0.0,
                      blur: 20.0,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSection(
                  'With Content',
                  'Glass containers with various child widgets',
                  [
                    _buildContentCard(
                      'Text Content',
                      'This is a glass container with text content inside.',
                      Icons.text_fields_rounded,
                    ),
                    const SizedBox(height: 12),
                    _buildContentCard(
                      'Icon & Text',
                      'Combine icons and text for rich content.',
                      Icons.star_rounded,
                    ),
                    const SizedBox(height: 12),
                    _buildContentCard(
                      'Button Inside',
                      'Interactive elements work great inside glass containers.',
                      Icons.touch_app_rounded,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSection('Animation', 'Smooth fade-in and scale animations', [
                  GlassContainer(
                    borderRadius: BorderRadius.circular(20),
                    padding: const EdgeInsets.all(20),
                    animate: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.animation_rounded,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Animated Glass',
                              style: GoogleFonts.manrope(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'This container animates on mount with fade-in and scale effects.',
                          style: GoogleFonts.manrope(
                            fontSize: 14,
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  GlassContainer(
                    borderRadius: BorderRadius.circular(20),
                    padding: const EdgeInsets.all(20),
                    animate: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.block_rounded,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'No Animation',
                              style: GoogleFonts.manrope(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'This container appears instantly without animation.',
                          style: GoogleFonts.manrope(
                            fontSize: 14,
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(
    String title,
    String description,
    List<Widget> children,
  ) {
    final isDark = _isDarkMode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.manrope(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: GoogleFonts.manrope(
            fontSize: 14,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
        ),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }

  Widget _buildDepthCard(
    String title,
    String description,
    GlassDepth depth,
    IconData icon,
  ) {
    final isDark = _isDarkMode;
    return GlassContainer(
      depth: depth,
      borderRadius: BorderRadius.circular(20),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (isDark ? Colors.white : Colors.black).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isDark ? Colors.white : Colors.black87,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.manrope(
                    fontSize: 13,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUseCaseCard() {
    final isDark = _isDarkMode;
    return GlassContainer(
      borderRadius: BorderRadius.circular(20),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.credit_card_rounded,
                color: isDark ? Colors.white : Colors.black87,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'Card Example',
                style: GoogleFonts.manrope(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Perfect for cards, modals, and content overlays. The glass effect creates a premium, modern look.',
            style: GoogleFonts.manrope(
              fontSize: 14,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavExample() {
    final isDark = _isDarkMode;
    return GlassContainer(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      blur: 30.0,
      opacity: 0.2,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_rounded, 'Home', isDark),
          _buildNavItem(Icons.search_rounded, 'Search', isDark),
          _buildNavItem(Icons.favorite_rounded, 'Favorites', isDark),
          _buildNavItem(Icons.person_rounded, 'Profile', isDark),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isDark) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isDark ? Colors.white : Colors.black87, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomCard(
    String title,
    String description, {
    double? blur,
    double? opacity,
    Color? tint,
    double borderWidth = 1.0,
  }) {
    final isDark = _isDarkMode;
    return GlassContainer(
      borderRadius: BorderRadius.circular(20),
      padding: const EdgeInsets.all(20),
      blur: blur,
      opacity: opacity,
      tint: tint,
      borderWidth: borderWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: GoogleFonts.manrope(
              fontSize: 13,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentCard(String title, String description, IconData icon) {
    final isDark = _isDarkMode;
    return GlassContainer(
      borderRadius: BorderRadius.circular(20),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (isDark ? Colors.white : Colors.black).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isDark ? Colors.white : Colors.black87,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.manrope(
                    fontSize: 13,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
