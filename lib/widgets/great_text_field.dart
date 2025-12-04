import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// A production-ready text field widget with validation and styling.
///
/// [GreatTextField] provides consistent input patterns with built-in
/// validation feedback, various states, and customization options.
///
/// Example usage:
/// ```dart
/// GreatTextField(
///   label: 'Email',
///   hintText: 'Enter your email',
///   prefixIcon: Icons.email,
///   validator: (value) => value?.contains('@') ?? false ? null : 'Invalid email',
/// )
/// ```
class GreatTextField extends StatefulWidget {
  /// Label text displayed above the field
  final String? label;

  /// Hint text displayed inside the field
  final String? hintText;

  /// Helper text displayed below the field
  final String? helperText;

  /// Text controller
  final TextEditingController? controller;

  /// Keyboard type
  final TextInputType keyboardType;

  /// Whether this is a password field
  final bool isPassword;

  /// Whether field is read only
  final bool readOnly;

  /// Whether field is disabled
  final bool isDisabled;

  /// Validation function
  final String? Function(String?)? validator;

  /// Auto-validate mode
  final AutovalidateMode autovalidateMode;

  /// Prefix icon
  final IconData? prefixIcon;

  /// Suffix icon (for non-password fields)
  final IconData? suffixIcon;

  /// Suffix icon callback
  final VoidCallback? onSuffixTap;

  /// Max lines (1 for single line, more for textarea)
  final int maxLines;

  /// Min lines
  final int minLines;

  /// Max length
  final int? maxLength;

  /// Input formatters
  final List<TextInputFormatter>? inputFormatters;

  /// On changed callback
  final ValueChanged<String>? onChanged;

  /// On submitted callback
  final ValueChanged<String>? onSubmitted;

  /// Focus node
  final FocusNode? focusNode;

  /// Text input action
  final TextInputAction? textInputAction;

  /// Size variant
  final TextFieldSize size;

  const GreatTextField({
    super.key,
    this.label,
    this.hintText,
    this.helperText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.readOnly = false,
    this.isDisabled = false,
    this.validator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.maxLines = 1,
    this.minLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.textInputAction,
    this.size = TextFieldSize.medium,
  });

  @override
  State<GreatTextField> createState() => _GreatTextFieldState();
}

/// Text field size variants
enum TextFieldSize { small, medium, large }

class _GreatTextFieldState extends State<GreatTextField> {
  late bool _obscureText;
  late FocusNode _focusNode;
  bool _isFocused = false;
  String? _errorText;
  bool _hasInteracted = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  void _validateField(String value) {
    if (widget.validator != null && _hasInteracted) {
      setState(() {
        _errorText = widget.validator!(value);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final sizeConfig = _getSizeConfig();
    final hasError = _errorText != null;
    final isDisabled = widget.isDisabled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Text(
                widget.label!,
                style: GoogleFonts.manrope(
                  fontSize: sizeConfig.labelSize,
                  fontWeight: FontWeight.w600,
                  color: isDisabled
                      ? const Color(0xFFA1A1AA)
                      : hasError
                          ? const Color(0xFFEF4444)
                          : const Color(0xFF18181B),
                ),
              ),
            ],
          ),
          SizedBox(height: sizeConfig.labelSpacing),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
            boxShadow: _isFocused && !hasError && !isDisabled
                ? [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withOpacity(0.15),
                      blurRadius: 0,
                      spreadRadius: 3,
                    ),
                  ]
                : hasError
                    ? [
                        BoxShadow(
                          color: const Color(0xFFEF4444).withOpacity(0.15),
                          blurRadius: 0,
                          spreadRadius: 3,
                        ),
                      ]
                    : null,
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            keyboardType: widget.keyboardType,
            obscureText: _obscureText,
            readOnly: widget.readOnly,
            enabled: !isDisabled,
            maxLines: _obscureText ? 1 : widget.maxLines,
            minLines: widget.minLines,
            maxLength: widget.maxLength,
            inputFormatters: widget.inputFormatters,
            textInputAction: widget.textInputAction,
            style: GoogleFonts.manrope(
              fontSize: sizeConfig.fontSize,
              fontWeight: FontWeight.w500,
              color: isDisabled ? const Color(0xFFA1A1AA) : const Color(0xFF18181B),
            ),
            onChanged: (value) {
              if (!_hasInteracted) {
                setState(() => _hasInteracted = true);
              }
              _validateField(value);
              widget.onChanged?.call(value);
            },
            onSubmitted: widget.onSubmitted,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: GoogleFonts.manrope(
                fontSize: sizeConfig.fontSize,
                fontWeight: FontWeight.w400,
                color: const Color(0xFFA1A1AA),
              ),
              counterText: '',
              prefixIcon: widget.prefixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(left: sizeConfig.horizontalPadding, right: 12),
                      child: Icon(
                        widget.prefixIcon,
                        size: sizeConfig.iconSize,
                        color: isDisabled
                            ? const Color(0xFFA1A1AA)
                            : hasError
                                ? const Color(0xFFEF4444)
                                : _isFocused
                                    ? const Color(0xFF6366F1)
                                    : const Color(0xFF71717A),
                      ),
                    )
                  : null,
              prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
              suffixIcon: _buildSuffixIcon(sizeConfig, hasError, isDisabled),
              suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
              contentPadding: EdgeInsets.symmetric(
                horizontal: sizeConfig.horizontalPadding,
                vertical: sizeConfig.verticalPadding,
              ),
              filled: true,
              fillColor: isDisabled ? const Color(0xFFF4F4F5) : Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
                borderSide: BorderSide(
                  color: const Color(0xFFE4E4E7),
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
                borderSide: BorderSide(
                  color: hasError ? const Color(0xFFEF4444) : const Color(0xFFE4E4E7),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
                borderSide: BorderSide(
                  color: hasError ? const Color(0xFFEF4444) : const Color(0xFF6366F1),
                  width: 2,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
                borderSide: const BorderSide(
                  color: Color(0xFFE4E4E7),
                  width: 1,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
                borderSide: const BorderSide(
                  color: Color(0xFFEF4444),
                  width: 1,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
                borderSide: const BorderSide(
                  color: Color(0xFFEF4444),
                  width: 2,
                ),
              ),
            ),
          ),
        ),
        if (_errorText != null || widget.helperText != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              if (_errorText != null) ...[
                const Icon(
                  Icons.error_outline_rounded,
                  size: 14,
                  color: Color(0xFFEF4444),
                ),
                const SizedBox(width: 4),
              ],
              Expanded(
                child: Text(
                  _errorText ?? widget.helperText ?? '',
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _errorText != null
                        ? const Color(0xFFEF4444)
                        : const Color(0xFF71717A),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget? _buildSuffixIcon(_SizeConfig sizeConfig, bool hasError, bool isDisabled) {
    if (widget.isPassword) {
      return Padding(
        padding: EdgeInsets.only(right: sizeConfig.horizontalPadding, left: 12),
        child: GestureDetector(
          onTap: () => setState(() => _obscureText = !_obscureText),
          child: Icon(
            _obscureText ? Icons.visibility_off_rounded : Icons.visibility_rounded,
            size: sizeConfig.iconSize,
            color: const Color(0xFF71717A),
          ),
        ),
      );
    }

    if (widget.suffixIcon != null) {
      return Padding(
        padding: EdgeInsets.only(right: sizeConfig.horizontalPadding, left: 12),
        child: GestureDetector(
          onTap: widget.onSuffixTap,
          child: Icon(
            widget.suffixIcon,
            size: sizeConfig.iconSize,
            color: isDisabled ? const Color(0xFFA1A1AA) : const Color(0xFF71717A),
          ),
        ),
      );
    }

    return null;
  }

  _SizeConfig _getSizeConfig() {
    return switch (widget.size) {
      TextFieldSize.small => _SizeConfig(
          fontSize: 13,
          labelSize: 12,
          iconSize: 16,
          horizontalPadding: 12,
          verticalPadding: 10,
          borderRadius: 8,
          labelSpacing: 4,
        ),
      TextFieldSize.medium => _SizeConfig(
          fontSize: 14,
          labelSize: 13,
          iconSize: 18,
          horizontalPadding: 14,
          verticalPadding: 14,
          borderRadius: 10,
          labelSpacing: 6,
        ),
      TextFieldSize.large => _SizeConfig(
          fontSize: 16,
          labelSize: 14,
          iconSize: 20,
          horizontalPadding: 16,
          verticalPadding: 16,
          borderRadius: 12,
          labelSpacing: 8,
        ),
    };
  }
}

class _SizeConfig {
  final double fontSize;
  final double labelSize;
  final double iconSize;
  final double horizontalPadding;
  final double verticalPadding;
  final double borderRadius;
  final double labelSpacing;

  _SizeConfig({
    required this.fontSize,
    required this.labelSize,
    required this.iconSize,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.borderRadius,
    required this.labelSpacing,
  });
}

// ============================================================================
// DEMO SCREEN
// ============================================================================

class GreatTextFieldDemo extends StatefulWidget {
  const GreatTextFieldDemo({super.key});

  @override
  State<GreatTextFieldDemo> createState() => _GreatTextFieldDemoState();
}

class _GreatTextFieldDemoState extends State<GreatTextFieldDemo> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Text Field', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Basic Input',
              'Standard text input fields',
              [
                GreatTextField(
                  label: 'Full Name',
                  hintText: 'Enter your full name',
                  prefixIcon: Icons.person_rounded,
                ),
                const SizedBox(height: 16),
                GreatTextField(
                  label: 'Email Address',
                  hintText: 'Enter your email',
                  prefixIcon: Icons.email_rounded,
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Password Input',
              'Secure password fields with toggle visibility',
              [
                GreatTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  prefixIcon: Icons.lock_rounded,
                  isPassword: true,
                  controller: _passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Sizes',
              'Three size presets for different contexts',
              [
                GreatTextField(
                  label: 'Small',
                  hintText: 'Small input',
                  size: TextFieldSize.small,
                ),
                const SizedBox(height: 16),
                GreatTextField(
                  label: 'Medium (Default)',
                  hintText: 'Medium input',
                  size: TextFieldSize.medium,
                ),
                const SizedBox(height: 16),
                GreatTextField(
                  label: 'Large',
                  hintText: 'Large input',
                  size: TextFieldSize.large,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'With Helper Text',
              'Additional context below the field',
              [
                GreatTextField(
                  label: 'Username',
                  hintText: 'Choose a username',
                  prefixIcon: Icons.alternate_email_rounded,
                  helperText: 'Username can contain letters, numbers, and underscores',
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Textarea',
              'Multi-line text input',
              [
                GreatTextField(
                  label: 'Bio',
                  hintText: 'Tell us about yourself...',
                  maxLines: 4,
                  minLines: 3,
                  maxLength: 200,
                  helperText: 'Max 200 characters',
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'States',
              'Disabled and read-only states',
              [
                GreatTextField(
                  label: 'Disabled Field',
                  hintText: 'This field is disabled',
                  isDisabled: true,
                  prefixIcon: Icons.block_rounded,
                ),
                const SizedBox(height: 16),
                GreatTextField(
                  label: 'Read Only',
                  hintText: 'This field is read only',
                  readOnly: true,
                  controller: TextEditingController(text: 'Read only value'),
                  suffixIcon: Icons.lock_rounded,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              'With Suffix Icon',
              'Custom suffix icons with actions',
              [
                GreatTextField(
                  label: 'Search',
                  hintText: 'Search for something...',
                  prefixIcon: Icons.search_rounded,
                  suffixIcon: Icons.mic_rounded,
                  onSuffixTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Voice search activated', style: GoogleFonts.manrope()),
                      behavior: SnackBarBehavior.floating,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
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
