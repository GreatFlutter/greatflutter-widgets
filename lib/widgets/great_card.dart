import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A versatile, production-ready card widget with multiple variants.
///
/// [GreatCard] provides a consistent container pattern with customizable
/// styling, hover effects, and optional interactivity.
///
/// Example usage:
/// ```dart
/// GreatCard(
///   variant: CardVariant.elevated,
///   child: Text('Card content'),
///   onTap: () => print('Tapped'),
/// )
/// ```
class GreatCard extends StatefulWidget {
  /// The card's content
  final Widget child;

  /// Visual variant of the card
  final CardVariant variant;

  /// Card padding
  final EdgeInsets padding;

  /// Optional custom background color
  final Color? backgroundColor;

  /// Border radius
  final double borderRadius;

  /// Callback when card is tapped
  final VoidCallback? onTap;

  /// Optional header widget
  final Widget? header;

  /// Optional footer widget
  final Widget? footer;

  /// Whether to show a colored accent border on the left
  final Color? accentColor;

  const GreatCard({
    super.key,
    required this.child,
    this.variant = CardVariant.outlined,
    this.padding = const EdgeInsets.all(16),
    this.backgroundColor,
    this.borderRadius = 14,
    this.onTap,
    this.header,
    this.footer,
    this.accentColor,
  });

  /// Creates a card optimized for displaying statistics
  factory GreatCard.stat({
    Key? key,
    required String label,
    required String value,
    IconData? icon,
    Color? iconColor,
    String? trend,
    bool isPositive = true,
    VoidCallback? onTap,
  }) {
    return GreatCard(
      key: key,
      variant: CardVariant.outlined,
      onTap: onTap,
      child: _StatCardContent(
        label: label,
        value: value,
        icon: icon,
        iconColor: iconColor,
        trend: trend,
        isPositive: isPositive,
      ),
    );
  }

  /// Creates a card optimized for list items
  factory GreatCard.listItem({
    Key? key,
    required String title,
    String? subtitle,
    Widget? leading,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return GreatCard(
      key: key,
      variant: CardVariant.outlined,
      padding: const EdgeInsets.all(12),
      onTap: onTap,
      child: _ListItemContent(
        title: title,
        subtitle: subtitle,
        leading: leading,
        trailing: trailing,
      ),
    );
  }

  @override
  State<GreatCard> createState() => _GreatCardState();
}

/// Card visual variants
enum CardVariant {
  /// Card with border, no shadow
  outlined,

  /// Card with subtle shadow
  elevated,

  /// Filled card with background color
  filled,

  /// Ghost card with minimal styling
  ghost,
}

class _GreatCardState extends State<GreatCard> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final config = _getVariantConfig();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: widget.onTap != null ? (_) => setState(() => _isPressed = true) : null,
        onTapUp: widget.onTap != null ? (_) => setState(() => _isPressed = false) : null,
        onTapCancel: widget.onTap != null ? () => setState(() => _isPressed = false) : null,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? config.backgroundColor,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: config.borderColor != null
                ? Border.all(
                    color: _isHovered && widget.onTap != null
                        ? const Color(0xFF6366F1).withOpacity(0.5)
                        : config.borderColor!,
                    width: 1,
                  )
                : null,
            boxShadow: config.shadow != null
                ? [
                    BoxShadow(
                      color: config.shadow!.withOpacity(
                        _isHovered && widget.onTap != null ? 0.12 : 0.06,
                      ),
                      blurRadius: _isHovered && widget.onTap != null ? 20 : 12,
                      offset: Offset(0, _isHovered && widget.onTap != null ? 8 : 4),
                    ),
                  ]
                : null,
          ),
          transform: Matrix4.identity()
            ..scale(_isPressed ? 0.98 : 1.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.accentColor != null)
                  Container(
                    width: 4,
                    color: widget.accentColor,
                  ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (widget.header != null) widget.header!,
                      Padding(
                        padding: widget.padding,
                        child: widget.child,
                      ),
                      if (widget.footer != null) widget.footer!,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _VariantConfig _getVariantConfig() {
    return switch (widget.variant) {
      CardVariant.outlined => _VariantConfig(
          backgroundColor: Colors.white,
          borderColor: const Color(0xFFE4E4E7),
          shadow: null,
        ),
      CardVariant.elevated => _VariantConfig(
          backgroundColor: Colors.white,
          borderColor: null,
          shadow: Colors.black,
        ),
      CardVariant.filled => _VariantConfig(
          backgroundColor: const Color(0xFFF4F4F5),
          borderColor: null,
          shadow: null,
        ),
      CardVariant.ghost => _VariantConfig(
          backgroundColor: Colors.transparent,
          borderColor: null,
          shadow: null,
        ),
    };
  }
}

class _VariantConfig {
  final Color backgroundColor;
  final Color? borderColor;
  final Color? shadow;

  _VariantConfig({
    required this.backgroundColor,
    this.borderColor,
    this.shadow,
  });
}

// Stat card content helper
class _StatCardContent extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final String? trend;
  final bool isPositive;

  const _StatCardContent({
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
    this.trend,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (iconColor ?? const Color(0xFF6366F1)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: iconColor ?? const Color(0xFF6366F1),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF71717A),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              value,
              style: GoogleFonts.manrope(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF18181B),
              ),
            ),
            if (trend != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositive
                      ? const Color(0xFF10B981).withOpacity(0.1)
                      : const Color(0xFFEF4444).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPositive
                          ? Icons.trending_up_rounded
                          : Icons.trending_down_rounded,
                      size: 12,
                      color: isPositive
                          ? const Color(0xFF10B981)
                          : const Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      trend!,
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isPositive
                            ? const Color(0xFF10B981)
                            : const Color(0xFFEF4444),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

// List item content helper
class _ListItemContent extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;

  const _ListItemContent({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: GoogleFonts.manrope(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF18181B),
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: GoogleFonts.manrope(
                    fontSize: 13,
                    color: const Color(0xFF71717A),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

// ============================================================================
// DEMO SCREEN
// ============================================================================

class GreatCardDemo extends StatelessWidget {
  const GreatCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Card', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Variants',
              'Different visual styles for cards',
              [
                GreatCard(
                  variant: CardVariant.outlined,
                  child: _buildCardContent('Outlined Card', 'Card with border, no shadow'),
            ),
            const SizedBox(height: 12),
            GreatCard(
                  variant: CardVariant.elevated,
                  child: _buildCardContent('Elevated Card', 'Card with subtle shadow'),
            ),
            const SizedBox(height: 12),
            GreatCard(
                  variant: CardVariant.filled,
                  child: _buildCardContent('Filled Card', 'Card with background color'),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Interactive Cards',
              'Cards with tap interactions',
              [
            GreatCard(
                  variant: CardVariant.outlined,
                  onTap: () => _showSnackbar(context, 'Card tapped!'),
              child: Row(
                children: [
                  Container(
                        padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                          color: const Color(0xFF6366F1).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.touch_app_rounded,
                          color: Color(0xFF6366F1),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                              'Tap me!',
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        Text(
                              'This card has hover and tap effects',
                              style: GoogleFonts.manrope(
                                fontSize: 13,
                                color: const Color(0xFF71717A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 16,
                        color: Color(0xFF71717A),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 32),
            _buildSection(
              'Stat Cards',
              'Pre-built card for displaying statistics',
              [
                Row(
                  children: [
                    Expanded(
                      child: GreatCard.stat(
                        label: 'Revenue',
                        value: '\$12.5k',
                        icon: Icons.attach_money_rounded,
                        iconColor: const Color(0xFF10B981),
                        trend: '+12%',
                        isPositive: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GreatCard.stat(
                        label: 'Users',
                        value: '1,234',
                        icon: Icons.people_rounded,
                        iconColor: const Color(0xFF6366F1),
                        trend: '-3%',
                        isPositive: false,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GreatCard.stat(
                  label: 'Total Orders',
                  value: '8,456',
                  icon: Icons.shopping_bag_rounded,
                  iconColor: const Color(0xFFF59E0B),
                  trend: '+24%',
                  isPositive: true,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Accent Cards',
              'Cards with colored left accent',
              [
                GreatCard(
                  variant: CardVariant.outlined,
                  accentColor: const Color(0xFF10B981),
                  child: _buildCardContent('Success', 'Operation completed successfully'),
                ),
                const SizedBox(height: 12),
                GreatCard(
                  variant: CardVariant.outlined,
                  accentColor: const Color(0xFFEF4444),
                  child: _buildCardContent('Error', 'Something went wrong'),
            ),
            const SizedBox(height: 12),
            GreatCard(
                  variant: CardVariant.outlined,
                  accentColor: const Color(0xFFF59E0B),
                  child: _buildCardContent('Warning', 'Please review before continuing'),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'List Item Cards',
              'Cards optimized for list views',
              [
                GreatCard.listItem(
                  title: 'John Doe',
                  subtitle: 'john@example.com',
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF6366F1),
                    child: Text('JD', style: TextStyle(color: Colors.white)),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showSnackbar(context, 'John Doe tapped'),
                ),
                const SizedBox(height: 8),
                GreatCard.listItem(
                  title: 'Jane Smith',
                  subtitle: 'jane@example.com',
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF10B981),
                    child: Text('JS', style: TextStyle(color: Colors.white)),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showSnackbar(context, 'Jane Smith tapped'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String description, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.manrope(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF18181B),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: GoogleFonts.manrope(
            fontSize: 14,
            color: const Color(0xFF71717A),
          ),
        ),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }

  Widget _buildCardContent(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.manrope(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF18181B),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: GoogleFonts.manrope(
            fontSize: 14,
            color: const Color(0xFF71717A),
          ),
        ),
      ],
    );
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.manrope()),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
