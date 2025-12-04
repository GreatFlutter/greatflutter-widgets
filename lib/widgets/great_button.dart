import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// A highly customizable, production-ready button widget.
///
/// [GreatButton] provides multiple variants, sizes, and states for
/// building consistent button patterns across your application.
///
/// Example usage:
/// ```dart
/// GreatButton(
///   label: 'Submit',
///   onPressed: () => print('Pressed'),
///   variant: ButtonVariant.primary,
///   size: ButtonSize.medium,
/// )
/// ```
class GreatButton extends StatefulWidget {
  /// The button label text
  final String label;

  /// Callback when button is pressed
  final VoidCallback? onPressed;

  /// Visual variant of the button
  final ButtonVariant variant;

  /// Size preset for the button
  final ButtonSize size;

  /// Optional width - defaults to full width if null
  final double? width;

  /// Leading icon
  final IconData? leadingIcon;

  /// Trailing icon
  final IconData? trailingIcon;

  /// Whether the button is in loading state
  final bool isLoading;

  /// Whether the button is disabled
  final bool isDisabled;

  /// Whether to show full width
  final bool fullWidth;

  /// Custom border radius
  final double? borderRadius;

  /// Enable haptic feedback
  final bool enableHaptics;

  const GreatButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.width,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
    this.enableHaptics = true,
  });

  @override
  State<GreatButton> createState() => _GreatButtonState();
}

/// Button visual variants
enum ButtonVariant {
  /// Primary filled button
  primary,

  /// Secondary/muted button
  secondary,

  /// Outline/ghost button
  outline,

  /// Destructive/danger button
  destructive,

  /// Success button
  success,

  /// Ghost button with no background
  ghost,
}

/// Button size presets
enum ButtonSize {
  /// Small button - 36px height
  small,

  /// Medium button - 44px height
  medium,

  /// Large button - 52px height
  large,
}

class _GreatButtonState extends State<GreatButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isEnabled => !widget.isDisabled && !widget.isLoading && widget.onPressed != null;

  void _handleTapDown(TapDownDetails details) {
    if (_isEnabled) {
      setState(() => _isPressed = true);
      _controller.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  void _handleTap() {
    if (_isEnabled) {
      if (widget.enableHaptics) {
        HapticFeedback.lightImpact();
      }
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = _getVariantConfig();
    final sizeConfig = _getSizeConfig();

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.fullWidth ? double.infinity : widget.width,
          height: sizeConfig.height,
          decoration: BoxDecoration(
            color: _isEnabled
                ? (_isPressed ? config.pressedColor : config.backgroundColor)
                : config.disabledColor,
            borderRadius: BorderRadius.circular(
              widget.borderRadius ?? sizeConfig.borderRadius,
            ),
            border: config.borderColor != null
                ? Border.all(
                    color: _isEnabled
                        ? config.borderColor!
                        : config.borderColor!.withOpacity(0.5),
                    width: 1.5,
                  )
                : null,
            boxShadow: _isEnabled && config.hasShadow
                ? [
                    BoxShadow(
                      color: config.backgroundColor.withOpacity(0.3),
                      blurRadius: _isPressed ? 4 : 8,
                      offset: Offset(0, _isPressed ? 2 : 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isLoading) ...[
                SizedBox(
                  width: sizeConfig.iconSize,
                  height: sizeConfig.iconSize,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(config.textColor),
                  ),
                ),
                const SizedBox(width: 10),
              ] else if (widget.leadingIcon != null) ...[
                Icon(
                  widget.leadingIcon,
                  size: sizeConfig.iconSize,
                  color: _isEnabled
                      ? config.textColor
                      : config.textColor.withOpacity(0.5),
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.isLoading ? 'Loading...' : widget.label,
                  style: GoogleFonts.manrope(
                    fontSize: sizeConfig.fontSize,
                    fontWeight: FontWeight.w600,
                    color: _isEnabled
                        ? config.textColor
                        : config.textColor.withOpacity(0.5),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.trailingIcon != null && !widget.isLoading) ...[
                const SizedBox(width: 8),
                Icon(
                  widget.trailingIcon,
                  size: sizeConfig.iconSize,
                  color: _isEnabled
                      ? config.textColor
                      : config.textColor.withOpacity(0.5),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  _VariantConfig _getVariantConfig() {
    return switch (widget.variant) {
      ButtonVariant.primary => _VariantConfig(
          backgroundColor: const Color(0xFF6366F1),
          pressedColor: const Color(0xFF4F46E5),
          disabledColor: const Color(0xFFE0E7FF),
          textColor: Colors.white,
          hasShadow: true,
        ),
      ButtonVariant.secondary => _VariantConfig(
          backgroundColor: const Color(0xFFF4F4F5),
          pressedColor: const Color(0xFFE4E4E7),
          disabledColor: const Color(0xFFFAFAFA),
          textColor: const Color(0xFF18181B),
          hasShadow: false,
        ),
      ButtonVariant.outline => _VariantConfig(
          backgroundColor: Colors.transparent,
          pressedColor: const Color(0xFFF4F4F5),
          disabledColor: Colors.transparent,
          textColor: const Color(0xFF18181B),
          borderColor: const Color(0xFFE4E4E7),
          hasShadow: false,
        ),
      ButtonVariant.destructive => _VariantConfig(
          backgroundColor: const Color(0xFFEF4444),
          pressedColor: const Color(0xFFDC2626),
          disabledColor: const Color(0xFFFECACA),
          textColor: Colors.white,
          hasShadow: true,
        ),
      ButtonVariant.success => _VariantConfig(
          backgroundColor: const Color(0xFF10B981),
          pressedColor: const Color(0xFF059669),
          disabledColor: const Color(0xFFA7F3D0),
          textColor: Colors.white,
          hasShadow: true,
        ),
      ButtonVariant.ghost => _VariantConfig(
          backgroundColor: Colors.transparent,
          pressedColor: const Color(0xFFF4F4F5),
          disabledColor: Colors.transparent,
          textColor: const Color(0xFF6366F1),
          hasShadow: false,
        ),
    };
  }

  _SizeConfig _getSizeConfig() {
    return switch (widget.size) {
      ButtonSize.small => _SizeConfig(
          height: 36,
          fontSize: 13,
          iconSize: 16,
          borderRadius: 8,
        ),
      ButtonSize.medium => _SizeConfig(
          height: 44,
          fontSize: 14,
          iconSize: 18,
          borderRadius: 10,
        ),
      ButtonSize.large => _SizeConfig(
          height: 52,
          fontSize: 16,
          iconSize: 20,
          borderRadius: 12,
        ),
    };
  }
}

class _VariantConfig {
  final Color backgroundColor;
  final Color pressedColor;
  final Color disabledColor;
  final Color textColor;
  final Color? borderColor;
  final bool hasShadow;

  _VariantConfig({
    required this.backgroundColor,
    required this.pressedColor,
    required this.disabledColor,
    required this.textColor,
    this.borderColor,
    required this.hasShadow,
  });
}

class _SizeConfig {
  final double height;
  final double fontSize;
  final double iconSize;
  final double borderRadius;

  _SizeConfig({
    required this.height,
    required this.fontSize,
    required this.iconSize,
    required this.borderRadius,
  });
}

// ============================================================================
// DEMO SCREEN
// ============================================================================

class GreatButtonDemo extends StatefulWidget {
  const GreatButtonDemo({super.key});

  @override
  State<GreatButtonDemo> createState() => _GreatButtonDemoState();
}

class _GreatButtonDemoState extends State<GreatButtonDemo> {
  bool _isLoading = false;

  void _simulateLoading() {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Button', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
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
                GreatButton(
                  label: 'Primary Button',
                  onPressed: () {},
                  variant: ButtonVariant.primary,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Secondary Button',
                  onPressed: () {},
                  variant: ButtonVariant.secondary,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Outline Button',
                  onPressed: () {},
                  variant: ButtonVariant.outline,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Ghost Button',
                  onPressed: () {},
                  variant: ButtonVariant.ghost,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: GreatButton(
                        label: 'Success',
                        onPressed: () {},
                        variant: ButtonVariant.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GreatButton(
                        label: 'Destructive',
                        onPressed: () {},
                        variant: ButtonVariant.destructive,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Sizes',
              'Three size presets for different use cases',
              [
                GreatButton(
                  label: 'Small Button',
                  onPressed: () {},
                  size: ButtonSize.small,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Medium Button',
                  onPressed: () {},
                  size: ButtonSize.medium,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Large Button',
                  onPressed: () {},
                  size: ButtonSize.large,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'With Icons',
              'Buttons with leading or trailing icons',
              [
                GreatButton(
                  label: 'Add to Cart',
                  onPressed: () {},
                  leadingIcon: Icons.shopping_cart_rounded,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Continue',
                  onPressed: () {},
                  trailingIcon: Icons.arrow_forward_rounded,
                  variant: ButtonVariant.secondary,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Download',
                  onPressed: () {},
                  leadingIcon: Icons.download_rounded,
                  variant: ButtonVariant.outline,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'States',
              'Loading and disabled states',
              [
                GreatButton(
                  label: 'Submit',
                  onPressed: _simulateLoading,
                  isLoading: _isLoading,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'Disabled Button',
                  onPressed: () {},
                  isDisabled: true,
                ),
                const SizedBox(height: 12),
                GreatButton(
                  label: 'No Action',
                  onPressed: null,
                  variant: ButtonVariant.secondary,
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
