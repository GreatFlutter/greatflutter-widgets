import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A production-ready avatar widget with status indicators and groups.
///
/// [GreatAvatar] provides a consistent way to display user profile images,
/// initials, or icons with optional status indicators and badge counts.
///
/// Example usage:
/// ```dart
/// GreatAvatar(
///   initials: 'JD',
///   size: AvatarSize.medium,
///   status: AvatarStatus.online,
/// )
/// ```
class GreatAvatar extends StatelessWidget {
  /// Text initials to display (used when no image)
  final String? initials;

  /// Network image URL
  final String? imageUrl;

  /// Icon to display (used when no image or initials)
  final IconData? icon;

  /// Avatar size preset
  final AvatarSize size;

  /// Custom size in pixels (overrides size preset)
  final double? customSize;

  /// Avatar shape
  final AvatarShape shape;

  /// Background color
  final Color? backgroundColor;

  /// Text/icon color
  final Color? foregroundColor;

  /// Online status indicator
  final AvatarStatus? status;

  /// Badge count (notification count)
  final int? badgeCount;

  /// Border configuration
  final AvatarBorder? border;

  /// Callback when avatar is tapped
  final VoidCallback? onTap;

  const GreatAvatar({
    super.key,
    this.initials,
    this.imageUrl,
    this.icon,
    this.size = AvatarSize.medium,
    this.customSize,
    this.shape = AvatarShape.circle,
    this.backgroundColor,
    this.foregroundColor,
    this.status,
    this.badgeCount,
    this.border,
    this.onTap,
  });

  /// Creates an avatar group showing multiple avatars stacked
  static Widget group({
    Key? key,
    required List<GreatAvatar> avatars,
    int maxDisplay = 3,
    AvatarSize size = AvatarSize.medium,
    double overlap = 0.3,
  }) {
    return _AvatarGroup(
      key: key,
      avatars: avatars,
      maxDisplay: maxDisplay,
      size: size,
      overlap: overlap,
    );
  }

  double get _size {
    if (customSize != null) return customSize!;
    return switch (size) {
      AvatarSize.xs => 24,
      AvatarSize.small => 32,
      AvatarSize.medium => 40,
      AvatarSize.large => 48,
      AvatarSize.xl => 64,
      AvatarSize.xxl => 96,
    };
  }

  double get _fontSize {
    return switch (size) {
      AvatarSize.xs => 10,
      AvatarSize.small => 12,
      AvatarSize.medium => 14,
      AvatarSize.large => 16,
      AvatarSize.xl => 22,
      AvatarSize.xxl => 32,
    };
  }

  double get _statusSize {
    return switch (size) {
      AvatarSize.xs => 6,
      AvatarSize.small => 8,
      AvatarSize.medium => 10,
      AvatarSize.large => 12,
      AvatarSize.xl => 14,
      AvatarSize.xxl => 18,
    };
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? _getDefaultBackgroundColor();
    final fgColor = foregroundColor ?? Colors.white;

    Widget avatar = Container(
      width: _size,
      height: _size,
      decoration: BoxDecoration(
        shape: shape == AvatarShape.circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: shape == AvatarShape.rounded
            ? BorderRadius.circular(_size * 0.2)
            : shape == AvatarShape.square
                ? BorderRadius.circular(4)
                : null,
        color: bgColor,
        border: border != null
            ? Border.all(color: border!.color, width: border!.width)
            : null,
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: imageUrl == null
          ? Center(
              child: initials != null
                  ? Text(
                      initials!.substring(0, initials!.length.clamp(0, 2)).toUpperCase(),
                      style: GoogleFonts.manrope(
                        fontSize: _fontSize,
                        fontWeight: FontWeight.w600,
                        color: fgColor,
                      ),
                    )
                  : icon != null
                      ? Icon(icon, size: _size * 0.5, color: fgColor)
                      : Icon(Icons.person_rounded, size: _size * 0.5, color: fgColor),
            )
          : null,
    );

    // Wrap with status indicator or badge
    if (status != null || badgeCount != null) {
      avatar = Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          if (status != null)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: _statusSize,
                height: _statusSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getStatusColor(),
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          if (badgeCount != null && badgeCount! > 0)
            Positioned(
              right: -4,
              top: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                constraints: BoxConstraints(minWidth: _statusSize + 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Text(
                  badgeCount! > 99 ? '99+' : badgeCount.toString(),
                  style: GoogleFonts.manrope(
                    fontSize: _fontSize * 0.7,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      );
    }

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: avatar,
      );
    }

    return avatar;
  }

  Color _getDefaultBackgroundColor() {
    if (initials != null && initials!.isNotEmpty) {
      final colors = [
        const Color(0xFF6366F1),
        const Color(0xFF10B981),
        const Color(0xFFF59E0B),
        const Color(0xFFEF4444),
        const Color(0xFF8B5CF6),
        const Color(0xFF06B6D4),
        const Color(0xFFEC4899),
      ];
      return colors[initials!.codeUnitAt(0) % colors.length];
    }
    return const Color(0xFF6366F1);
  }

  Color _getStatusColor() {
    return switch (status) {
      AvatarStatus.online => const Color(0xFF10B981),
      AvatarStatus.offline => const Color(0xFF71717A),
      AvatarStatus.away => const Color(0xFFF59E0B),
      AvatarStatus.busy => const Color(0xFFEF4444),
      null => Colors.transparent,
    };
  }
}

/// Avatar size presets
enum AvatarSize { xs, small, medium, large, xl, xxl }

/// Avatar shape options
enum AvatarShape { circle, rounded, square }

/// Avatar status options
enum AvatarStatus { online, offline, away, busy }

/// Avatar border configuration
class AvatarBorder {
  final Color color;
  final double width;

  const AvatarBorder({
    this.color = Colors.white,
    this.width = 2,
  });
}

// Avatar group widget
class _AvatarGroup extends StatelessWidget {
  final List<GreatAvatar> avatars;
  final int maxDisplay;
  final AvatarSize size;
  final double overlap;

  const _AvatarGroup({
    super.key,
    required this.avatars,
    required this.maxDisplay,
    required this.size,
    required this.overlap,
  });

  double get _avatarSize {
    return switch (size) {
      AvatarSize.xs => 24,
      AvatarSize.small => 32,
      AvatarSize.medium => 40,
      AvatarSize.large => 48,
      AvatarSize.xl => 64,
      AvatarSize.xxl => 96,
    };
  }

  @override
  Widget build(BuildContext context) {
    final displayAvatars = avatars.take(maxDisplay).toList();
    final remaining = avatars.length - maxDisplay;

    return SizedBox(
      height: _avatarSize,
      child: Stack(
        children: [
          ...displayAvatars.asMap().entries.map((entry) {
            final index = entry.key;
            final avatar = entry.value;
            return Positioned(
              left: index * _avatarSize * (1 - overlap),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: GreatAvatar(
                  initials: avatar.initials,
                  imageUrl: avatar.imageUrl,
                  icon: avatar.icon,
                  size: size,
                  backgroundColor: avatar.backgroundColor,
                ),
              ),
            );
          }),
          if (remaining > 0)
            Positioned(
              left: displayAvatars.length * _avatarSize * (1 - overlap),
              child: Container(
                width: _avatarSize,
                height: _avatarSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFF4F4F5),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Center(
                  child: Text(
                    '+$remaining',
                    style: GoogleFonts.manrope(
                      fontSize: _avatarSize * 0.3,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF71717A),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO SCREEN
// ============================================================================

class GreatAvatarDemo extends StatelessWidget {
  const GreatAvatarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Avatar', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Sizes',
              'Six size presets from XS to XXL',
              [
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const GreatAvatar(initials: 'XS', size: AvatarSize.xs),
                    const GreatAvatar(initials: 'SM', size: AvatarSize.small),
                    const GreatAvatar(initials: 'MD', size: AvatarSize.medium),
                    const GreatAvatar(initials: 'LG', size: AvatarSize.large),
                    const GreatAvatar(initials: 'XL', size: AvatarSize.xl),
                    const GreatAvatar(initials: '2X', size: AvatarSize.xxl),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Shapes',
              'Circle, rounded, and square options',
              [
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    const GreatAvatar(
                      initials: 'AB',
                      size: AvatarSize.large,
                      shape: AvatarShape.circle,
                    ),
                    const GreatAvatar(
                      initials: 'CD',
                      size: AvatarSize.large,
                      shape: AvatarShape.rounded,
                    ),
                    const GreatAvatar(
                      initials: 'EF',
                      size: AvatarSize.large,
                      shape: AvatarShape.square,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Status Indicators',
              'Show user availability status',
              [
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    const GreatAvatar(
                      initials: 'ON',
                      size: AvatarSize.large,
                      status: AvatarStatus.online,
                      backgroundColor: Color(0xFF10B981),
                    ),
                    const GreatAvatar(
                      initials: 'AW',
                      size: AvatarSize.large,
                      status: AvatarStatus.away,
                      backgroundColor: Color(0xFFF59E0B),
                    ),
                    const GreatAvatar(
                      initials: 'BS',
                      size: AvatarSize.large,
                      status: AvatarStatus.busy,
                      backgroundColor: Color(0xFFEF4444),
                    ),
                    const GreatAvatar(
                      initials: 'OF',
                      size: AvatarSize.large,
                      status: AvatarStatus.offline,
                      backgroundColor: Color(0xFF71717A),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Badge Count',
              'Display notification counts',
              [
                Wrap(
                  spacing: 24,
                  runSpacing: 16,
                  children: [
                    const GreatAvatar(
                      initials: 'JD',
                      size: AvatarSize.large,
                      badgeCount: 3,
                    ),
                    const GreatAvatar(
                      initials: 'AB',
                      size: AvatarSize.large,
                      badgeCount: 99,
                      backgroundColor: Color(0xFF10B981),
                    ),
                    const GreatAvatar(
                      initials: 'XY',
                      size: AvatarSize.large,
                      badgeCount: 150,
                      backgroundColor: Color(0xFFF59E0B),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'With Icons',
              'Fallback icons when no initials',
              [
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    const GreatAvatar(
                      icon: Icons.person_rounded,
                      size: AvatarSize.large,
                    ),
                    const GreatAvatar(
                      icon: Icons.group_rounded,
                      size: AvatarSize.large,
                      backgroundColor: Color(0xFF10B981),
                    ),
                    const GreatAvatar(
                      icon: Icons.business_rounded,
                      size: AvatarSize.large,
                      backgroundColor: Color(0xFFF59E0B),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Avatar Group',
              'Stack multiple avatars together',
              [
                GreatAvatar.group(
                  avatars: const [
                    GreatAvatar(initials: 'JD'),
                    GreatAvatar(initials: 'AB', backgroundColor: Color(0xFF10B981)),
                    GreatAvatar(initials: 'CD', backgroundColor: Color(0xFFF59E0B)),
                    GreatAvatar(initials: 'EF', backgroundColor: Color(0xFFEF4444)),
                    GreatAvatar(initials: 'GH', backgroundColor: Color(0xFF8B5CF6)),
                  ],
                  maxDisplay: 3,
                  size: AvatarSize.large,
                ),
                const SizedBox(height: 16),
                GreatAvatar.group(
                  avatars: const [
                    GreatAvatar(initials: 'A'),
                    GreatAvatar(initials: 'B'),
                    GreatAvatar(initials: 'C'),
                    GreatAvatar(initials: 'D'),
                    GreatAvatar(initials: 'E'),
                    GreatAvatar(initials: 'F'),
                    GreatAvatar(initials: 'G'),
                  ],
                  maxDisplay: 5,
                  size: AvatarSize.medium,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'With Border',
              'Custom border styling',
              [
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    const GreatAvatar(
                      initials: 'BD',
                      size: AvatarSize.large,
                      border: AvatarBorder(color: Color(0xFF6366F1), width: 3),
                    ),
                    const GreatAvatar(
                      initials: 'GR',
                      size: AvatarSize.large,
                      backgroundColor: Color(0xFF10B981),
                      border: AvatarBorder(color: Color(0xFF10B981), width: 3),
                    ),
                  ],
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
}
