import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A production-ready badge widget for status and notification indicators.
///
/// [GreatBadge] provides consistent status labels, counters, and indicators
/// across your application with multiple variants and sizes.
///
/// Example usage:
/// ```dart
/// GreatBadge(
///   label: 'New',
///   variant: BadgeVariant.success,
///   size: BadgeSize.medium,
/// )
/// ```
class GreatBadge extends StatelessWidget {
  /// The badge label text
  final String label;

  /// Visual variant of the badge
  final BadgeVariant variant;

  /// Size preset for the badge
  final BadgeSize size;

  /// Optional leading icon
  final IconData? icon;

  /// Whether to show as a dot badge (no text)
  final bool isDot;

  /// Whether badge has pill shape (more rounded)
  final bool isPill;

  /// Whether badge has outline style
  final bool isOutline;

  const GreatBadge({
    super.key,
    required this.label,
    this.variant = BadgeVariant.primary,
    this.size = BadgeSize.medium,
    this.icon,
    this.isDot = false,
    this.isPill = false,
    this.isOutline = false,
  });

  /// Creates a notification counter badge
  factory GreatBadge.count({
    Key? key,
    required int count,
    BadgeVariant variant = BadgeVariant.danger,
    BadgeSize size = BadgeSize.small,
    int maxCount = 99,
  }) {
    return GreatBadge(
      key: key,
      label: count > maxCount ? '$maxCount+' : count.toString(),
      variant: variant,
      size: size,
      isPill: true,
    );
  }

  /// Creates a status indicator dot
  factory GreatBadge.dot({
    Key? key,
    BadgeVariant variant = BadgeVariant.success,
    double size = 8,
  }) {
    return GreatBadge(
      key: key,
      label: '',
      variant: variant,
      isDot: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = _getVariantConfig();
    final sizeConfig = _getSizeConfig();

    if (isDot) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: config.backgroundColor,
        ),
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: sizeConfig.horizontalPadding,
        vertical: sizeConfig.verticalPadding,
      ),
      decoration: BoxDecoration(
        color: isOutline ? Colors.transparent : config.backgroundColor,
        borderRadius: BorderRadius.circular(isPill ? 100 : sizeConfig.borderRadius),
        border: isOutline
            ? Border.all(color: config.backgroundColor, width: 1.5)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: sizeConfig.iconSize,
              color: isOutline ? config.backgroundColor : config.textColor,
            ),
            SizedBox(width: sizeConfig.iconSpacing),
          ],
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: sizeConfig.fontSize,
              fontWeight: FontWeight.w600,
              color: isOutline ? config.backgroundColor : config.textColor,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  _VariantConfig _getVariantConfig() {
    return switch (variant) {
      BadgeVariant.primary => _VariantConfig(
          backgroundColor: const Color(0xFF6366F1),
          textColor: Colors.white,
        ),
      BadgeVariant.secondary => _VariantConfig(
          backgroundColor: const Color(0xFFF4F4F5),
          textColor: const Color(0xFF71717A),
        ),
      BadgeVariant.success => _VariantConfig(
          backgroundColor: const Color(0xFF10B981),
          textColor: Colors.white,
        ),
      BadgeVariant.warning => _VariantConfig(
          backgroundColor: const Color(0xFFF59E0B),
          textColor: Colors.white,
        ),
      BadgeVariant.danger => _VariantConfig(
          backgroundColor: const Color(0xFFEF4444),
          textColor: Colors.white,
        ),
      BadgeVariant.info => _VariantConfig(
          backgroundColor: const Color(0xFF0EA5E9),
          textColor: Colors.white,
        ),
      BadgeVariant.subtle => _VariantConfig(
          backgroundColor: const Color(0xFFE0E7FF),
          textColor: const Color(0xFF6366F1),
        ),
    };
  }

  _SizeConfig _getSizeConfig() {
    return switch (size) {
      BadgeSize.small => _SizeConfig(
          fontSize: 10,
          horizontalPadding: 6,
          verticalPadding: 2,
          iconSize: 10,
          iconSpacing: 3,
          borderRadius: 4,
        ),
      BadgeSize.medium => _SizeConfig(
          fontSize: 12,
          horizontalPadding: 8,
          verticalPadding: 4,
          iconSize: 12,
          iconSpacing: 4,
          borderRadius: 6,
        ),
      BadgeSize.large => _SizeConfig(
          fontSize: 14,
          horizontalPadding: 12,
          verticalPadding: 6,
          iconSize: 14,
          iconSpacing: 6,
          borderRadius: 8,
        ),
    };
  }
}

/// Badge visual variants
enum BadgeVariant {
  primary,
  secondary,
  success,
  warning,
  danger,
  info,
  subtle,
}

/// Badge size presets
enum BadgeSize { small, medium, large }

class _VariantConfig {
  final Color backgroundColor;
  final Color textColor;

  _VariantConfig({
    required this.backgroundColor,
    required this.textColor,
  });
}

class _SizeConfig {
  final double fontSize;
  final double horizontalPadding;
  final double verticalPadding;
  final double iconSize;
  final double iconSpacing;
  final double borderRadius;

  _SizeConfig({
    required this.fontSize,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.iconSize,
    required this.iconSpacing,
    required this.borderRadius,
  });
}

// ============================================================================
// DEMO SCREEN
// ============================================================================

class GreatBadgeDemo extends StatelessWidget {
  const GreatBadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Badge', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Variants',
              'Different visual styles for various contexts',
              [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    GreatBadge(label: 'Primary', variant: BadgeVariant.primary),
                    GreatBadge(label: 'Secondary', variant: BadgeVariant.secondary),
                    GreatBadge(label: 'Success', variant: BadgeVariant.success),
                    GreatBadge(label: 'Warning', variant: BadgeVariant.warning),
                    GreatBadge(label: 'Danger', variant: BadgeVariant.danger),
                    GreatBadge(label: 'Info', variant: BadgeVariant.info),
                    GreatBadge(label: 'Subtle', variant: BadgeVariant.subtle),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Sizes',
              'Three size presets for different use cases',
              [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: const [
                    GreatBadge(label: 'Small', size: BadgeSize.small),
                    GreatBadge(label: 'Medium', size: BadgeSize.medium),
                    GreatBadge(label: 'Large', size: BadgeSize.large),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'With Icons',
              'Badges with leading icons',
              [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    GreatBadge(
                      label: 'Verified',
                      icon: Icons.check_circle_rounded,
                      variant: BadgeVariant.success,
                    ),
                    GreatBadge(
                      label: 'Pending',
                      icon: Icons.schedule_rounded,
                      variant: BadgeVariant.warning,
                    ),
                    GreatBadge(
                      label: 'Error',
                      icon: Icons.error_rounded,
                      variant: BadgeVariant.danger,
                    ),
                    GreatBadge(
                      label: 'New',
                      icon: Icons.auto_awesome_rounded,
                      variant: BadgeVariant.primary,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Pill Style',
              'More rounded badge shape',
              [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    GreatBadge(label: 'Active', variant: BadgeVariant.success, isPill: true),
                    GreatBadge(label: 'Inactive', variant: BadgeVariant.secondary, isPill: true),
                    GreatBadge(label: 'Premium', variant: BadgeVariant.primary, isPill: true),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Outline Style',
              'Badges with outline instead of fill',
              [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    GreatBadge(label: 'Primary', variant: BadgeVariant.primary, isOutline: true),
                    GreatBadge(label: 'Success', variant: BadgeVariant.success, isOutline: true),
                    GreatBadge(label: 'Warning', variant: BadgeVariant.warning, isOutline: true),
                    GreatBadge(label: 'Danger', variant: BadgeVariant.danger, isOutline: true),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Count Badges',
              'Notification counter badges',
              [
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _buildIconWithBadge(Icons.notifications_rounded, 3),
                    _buildIconWithBadge(Icons.mail_rounded, 12),
                    _buildIconWithBadge(Icons.shopping_cart_rounded, 99),
                    _buildIconWithBadge(Icons.chat_rounded, 150),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Status Dots',
              'Simple status indicators',
              [
                Wrap(
                  spacing: 24,
                  runSpacing: 16,
                  children: [
                    _buildStatusItem('Online', BadgeVariant.success),
                    _buildStatusItem('Away', BadgeVariant.warning),
                    _buildStatusItem('Busy', BadgeVariant.danger),
                    _buildStatusItem('Offline', BadgeVariant.secondary),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Use Cases',
              'Common badge patterns',
              [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE4E4E7)),
                  ),
                  child: Column(
                    children: [
                      _buildListItem('Pro Plan', const GreatBadge(label: 'Current', variant: BadgeVariant.success, isPill: true, size: BadgeSize.small)),
                      const Divider(height: 24),
                      _buildListItem('Version 2.0', const GreatBadge(label: 'New', variant: BadgeVariant.primary, isPill: true, size: BadgeSize.small)),
                      const Divider(height: 24),
                      _buildListItem('Beta Feature', const GreatBadge(label: 'Beta', variant: BadgeVariant.warning, isPill: true, size: BadgeSize.small)),
                      const Divider(height: 24),
                      _buildListItem('Deprecated', const GreatBadge(label: 'Deprecated', variant: BadgeVariant.danger, isPill: true, size: BadgeSize.small)),
                    ],
                  ),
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

  Widget _buildIconWithBadge(IconData icon, int count) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF4F4F5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 24, color: const Color(0xFF71717A)),
        ),
        Positioned(
          right: -6,
          top: -6,
          child: GreatBadge.count(count: count),
        ),
      ],
    );
  }

  Widget _buildStatusItem(String label, BadgeVariant variant) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GreatBadge.dot(variant: variant),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF18181B),
          ),
        ),
      ],
    );
  }

  Widget _buildListItem(String title, Widget trailing) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.manrope(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF18181B),
          ),
        ),
        trailing,
      ],
    );
  }
}
