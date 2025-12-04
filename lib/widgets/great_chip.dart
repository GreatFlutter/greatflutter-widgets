import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// GreatChip - Filter and action chips
class GreatChip extends StatefulWidget {
  final String label;
  final VoidCallback? onDeleted;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isSelected;
  final ChipType type;

  const GreatChip({
    Key? key,
    required this.label,
    this.onDeleted,
    this.onPressed,
    this.icon,
    this.isSelected = false,
    this.type = ChipType.filter,
  }) : super(key: key);

  @override
  State<GreatChip> createState() => _GreatChipState();
}

enum ChipType { filter, choice, action }

class _GreatChipState extends State<GreatChip> {
  late bool _isSelected;

  @override
  void initState() {
    super.initState();
    _isSelected = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.type == ChipType.choice) {
          setState(() => _isSelected = !_isSelected);
        }
        widget.onPressed?.call();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          border: Border.all(
            color: _getBorderColor(),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null) ...[
              Icon(
                widget.icon,
                size: 16,
                color: _getTextColor(),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              widget.label,
              style: TextStyle(
                color: _getTextColor(),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (widget.onDeleted != null) ...[
              const SizedBox(width: 6),
              GestureDetector(
                onTap: widget.onDeleted,
                child: Icon(
                  Icons.close,
                  size: 16,
                  color: _getTextColor(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (widget.type == ChipType.choice && _isSelected) {
      return Colors.blue.withOpacity(0.2);
    }
    return Colors.grey[100]!;
  }

  Color _getBorderColor() {
    if (widget.type == ChipType.choice && _isSelected) {
      return Colors.blue;
    }
    return Colors.grey[300]!;
  }

  Color _getTextColor() {
    if (widget.type == ChipType.choice && _isSelected) {
      return Colors.blue;
    }
    return Colors.grey[800]!;
  }
}

class GreatChipDemo extends StatefulWidget {
  const GreatChipDemo({Key? key}) : super(key: key);

  @override
  State<GreatChipDemo> createState() => _GreatChipDemoState();
}

class _GreatChipDemoState extends State<GreatChipDemo> {
  Set<String> selectedFilters = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatChip'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Chips',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                GreatChip(
                  label: 'Flutter',
                  type: ChipType.filter,
                ).animate().slideY(begin: 0.3, duration: 300.ms),
                GreatChip(
                  label: 'Dart',
                  type: ChipType.filter,
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 50.ms),
                GreatChip(
                  label: 'Mobile',
                  type: ChipType.filter,
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 100.ms),
                GreatChip(
                  label: 'UI/UX',
                  type: ChipType.filter,
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 150.ms),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Choice Chips (Select Multiple)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                GreatChip(
                  label: 'Option 1',
                  type: ChipType.choice,
                  onPressed: () => setState(() {
                    selectedFilters.contains('1')
                      ? selectedFilters.remove('1')
                      : selectedFilters.add('1');
                  }),
                  isSelected: selectedFilters.contains('1'),
                ).animate().slideY(begin: 0.3, duration: 300.ms),
                GreatChip(
                  label: 'Option 2',
                  type: ChipType.choice,
                  onPressed: () => setState(() {
                    selectedFilters.contains('2')
                      ? selectedFilters.remove('2')
                      : selectedFilters.add('2');
                  }),
                  isSelected: selectedFilters.contains('2'),
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 50.ms),
                GreatChip(
                  label: 'Option 3',
                  type: ChipType.choice,
                  onPressed: () => setState(() {
                    selectedFilters.contains('3')
                      ? selectedFilters.remove('3')
                      : selectedFilters.add('3');
                  }),
                  isSelected: selectedFilters.contains('3'),
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 100.ms),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Action Chips',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                GreatChip(
                  label: 'Delete',
                  type: ChipType.action,
                  icon: Icons.delete,
                  onDeleted: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Deleted!')),
                  ),
                ).animate().slideY(begin: 0.3, duration: 300.ms),
                GreatChip(
                  label: 'Flutter',
                  type: ChipType.action,
                  onDeleted: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Removed!')),
                  ),
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 50.ms),
                GreatChip(
                  label: 'Tags',
                  type: ChipType.action,
                  icon: Icons.label,
                  onDeleted: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Tag removed!')),
                  ),
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 100.ms),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'With Icons',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                const GreatChip(
                  label: 'Favorite',
                  icon: Icons.favorite,
                ).animate().slideY(begin: 0.3, duration: 300.ms),
                const GreatChip(
                  label: 'Check',
                  icon: Icons.check_circle,
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 50.ms),
                const GreatChip(
                  label: 'Settings',
                  icon: Icons.settings,
                ).animate().slideY(begin: 0.3, duration: 300.ms, delay: 100.ms),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
