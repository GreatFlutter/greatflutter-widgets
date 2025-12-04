import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

// Import all widgets
import 'widgets/great_accordion.dart';
import 'widgets/great_alert.dart';
import 'widgets/great_app_bar.dart';
import 'widgets/great_avatar.dart';
import 'widgets/great_badge.dart';
import 'widgets/great_bottom_sheet.dart';
import 'widgets/great_button.dart';
import 'widgets/great_card.dart';
import 'widgets/great_carousel.dart';
import 'widgets/great_chip.dart';
import 'widgets/great_drawer.dart';
import 'widgets/great_glass_container.dart';
import 'widgets/great_grid.dart';
import 'widgets/great_list_tile.dart';
import 'widgets/great_loading.dart';
import 'widgets/great_snackbar.dart';
import 'widgets/great_stepper.dart';
import 'widgets/great_tab_bar.dart';
import 'widgets/great_text_field.dart';
import 'widgets/great_timeline.dart';
import 'widgets/great_tooltip.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const GreatWidgetsApp());
}

// App Color Palette
class AppColors {
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color secondary = Color(0xFF0EA5E9);
  static const Color accent = Color(0xFFF59E0B);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color surface = Color(0xFFFAFAFA);
  static const Color surfaceDark = Color(0xFF18181B);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF18181B);
  static const Color textSecondary = Color(0xFF71717A);
  static const Color border = Color(0xFFE4E4E7);
}

class GreatWidgetsApp extends StatelessWidget {
  const GreatWidgetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Great Flutter Widgets',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
          surface: AppColors.surface,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.manropeTextTheme(
          Theme.of(context).textTheme,
        ),
        appBarTheme: AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: GoogleFonts.manrope(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          iconTheme: const IconThemeData(color: AppColors.textPrimary),
        ),
        scaffoldBackgroundColor: AppColors.surface,
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.border, width: 1),
          ),
          color: AppColors.cardBg,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: GoogleFonts.manrope(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.manropeTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: const WidgetShowcase(),
    );
  }
}

class WidgetShowcase extends StatefulWidget {
  const WidgetShowcase({super.key});

  @override
  State<WidgetShowcase> createState() => _WidgetShowcaseState();
}

class _WidgetShowcaseState extends State<WidgetShowcase> {
  final List<WidgetCategory> categories = [
    WidgetCategory(
      name: 'Actions',
      widgets: [
        WidgetItem(
          name: 'Button',
          description: 'Interactive buttons with variants',
          icon: Icons.smart_button_rounded,
          color: AppColors.primary,
          page: const GreatButtonDemo(),
        ),
        WidgetItem(
          name: 'Chip',
          description: 'Filter and action chips',
          icon: Icons.label_rounded,
          color: const Color(0xFFA855F7),
          page: const GreatChipDemo(),
        ),
      ],
    ),
    WidgetCategory(
      name: 'Data Display',
      widgets: [
        WidgetItem(
          name: 'Card',
          description: 'Content containers',
          icon: Icons.credit_card_rounded,
          color: const Color(0xFFF97316),
          page: const GreatCardDemo(),
        ),
        WidgetItem(
          name: 'Avatar',
          description: 'User profile images',
          icon: Icons.account_circle_rounded,
          color: const Color(0xFF8B5CF6),
          page: const GreatAvatarDemo(),
        ),
        WidgetItem(
          name: 'Badge',
          description: 'Status indicators',
          icon: Icons.verified_rounded,
          color: const Color(0xFFEC4899),
          page: const GreatBadgeDemo(),
        ),
        WidgetItem(
          name: 'Carousel',
          description: 'Swipeable content',
          icon: Icons.view_carousel_rounded,
          color: const Color(0xFF06B6D4),
          page: const GreatCarouselDemo(),
        ),
        WidgetItem(
          name: 'Timeline',
          description: 'Event sequences',
          icon: Icons.timeline_rounded,
          color: const Color(0xFF059669),
          page: const GreatTimelineDemo(),
        ),
        WidgetItem(
          name: 'Grid',
          description: 'Grid layouts',
          icon: Icons.grid_view_rounded,
          color: const Color(0xFFEF4444),
          page: const GreatGridDemo(),
        ),
        WidgetItem(
          name: 'List Tile',
          description: 'List item components',
          icon: Icons.list_rounded,
          color: const Color(0xFF0EA5E9),
          page: const GreatListTileDemo(),
        ),
        WidgetItem(
          name: 'Glass Container',
          description: 'Frosted glass effects',
          icon: Icons.blur_on_rounded,
          color: const Color(0xFF06B6D4),
          page: const GreatGlassContainerDemo(),
        ),
      ],
    ),
    WidgetCategory(
      name: 'Form Elements',
      widgets: [
        WidgetItem(
          name: 'Text Field',
          description: 'Input fields with validation',
          icon: Icons.text_fields_rounded,
          color: const Color(0xFF7C3AED),
          page: const GreatTextFieldDemo(),
        ),
      ],
    ),
    WidgetCategory(
      name: 'Feedback',
      widgets: [
        WidgetItem(
          name: 'Alert',
          description: 'Dialog notifications',
          icon: Icons.warning_amber_rounded,
          color: const Color(0xFFF59E0B),
          page: const AlertDemoPage(),
        ),
        WidgetItem(
          name: 'Snackbar',
          description: 'Toast messages',
          icon: Icons.message_rounded,
          color: const Color(0xFF22C55E),
          page: const GreatSnackbarDemo(),
        ),
        WidgetItem(
          name: 'Loading',
          description: 'Progress indicators',
          icon: Icons.hourglass_empty_rounded,
          color: const Color(0xFFD946EF),
          page: const GreatLoadingDemo(),
        ),
        WidgetItem(
          name: 'Tooltip',
          description: 'Contextual hints',
          icon: Icons.info_outline_rounded,
          color: const Color(0xFFDB2777),
          page: const GreatTooltipDemo(),
        ),
      ],
    ),
    WidgetCategory(
      name: 'Navigation',
      widgets: [
        WidgetItem(
          name: 'App Bar',
          description: 'Top navigation bar',
          icon: Icons.web_asset_rounded,
          color: const Color(0xFF3B82F6),
          page: const GreatAppBarDemo(),
        ),
        WidgetItem(
          name: 'Drawer',
          description: 'Side navigation',
          icon: Icons.menu_rounded,
          color: const Color(0xFF84CC16),
          page: const GreatDrawerDemo(),
        ),
        WidgetItem(
          name: 'Tab Bar',
          description: 'Tabbed navigation',
          icon: Icons.tab_rounded,
          color: const Color(0xFF0891B2),
          page: const GreatTabBarDemo(),
        ),
        WidgetItem(
          name: 'Stepper',
          description: 'Multi-step flows',
          icon: Icons.linear_scale_rounded,
          color: const Color(0xFFF43F5E),
          page: const GreatStepperDemo(),
        ),
        WidgetItem(
          name: 'Bottom Sheet',
          description: 'Modal actions',
          icon: Icons.vertical_align_bottom_rounded,
          color: const Color(0xFF14B8A6),
          page: const BottomSheetDemoPage(),
        ),
      ],
    ),
    WidgetCategory(
      name: 'Layout',
      widgets: [
        WidgetItem(
          name: 'Accordion',
          description: 'Expandable sections',
          icon: Icons.expand_more_rounded,
          color: const Color(0xFF10B981),
          page: const GreatAccordionDemo(),
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Premium Header
          SliverToBoxAdapter(
            child: _buildHeader(context),
          ),
          // Stats Bar
          SliverToBoxAdapter(
            child: _buildStatsBar(),
          ),
          // Widget Categories
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final category = categories[index];
                  return _buildCategory(context, category, index);
                },
                childCount: categories.length,
              ),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 40)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        left: 20,
        right: 20,
        bottom: 24,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF6366F1),
            Color(0xFF8B5CF6),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.widgets_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.flutter_dash, color: Colors.white, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      'Flutter 3.x',
                      style: GoogleFonts.manrope(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ).animate().fadeIn(duration: 400.ms),
          const SizedBox(height: 24),
          Text(
            'Great Widgets',
            style: GoogleFonts.manrope(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.1,
            ),
          ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideX(begin: -0.1),
          const SizedBox(height: 8),
          Text(
            'Production-ready Flutter components\nfor modern applications',
            style: GoogleFonts.manrope(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: Colors.white.withOpacity(0.85),
              height: 1.5,
            ),
          ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
        ],
      ),
    );
  }

  Widget _buildStatsBar() {
    final totalWidgets = categories.fold<int>(
      0,
      (sum, category) => sum + category.widgets.length,
    );

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildStatItem('$totalWidgets', 'Widgets', Icons.widgets_outlined),
          _buildStatDivider(),
          _buildStatItem('${categories.length}', 'Categories', Icons.category_outlined),
          _buildStatDivider(),
          _buildStatItem('100%', 'Null Safe', Icons.verified_outlined),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms, delay: 300.ms).slideY(begin: 0.1);
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.manrope(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 40,
      color: AppColors.border,
    );
  }

  Widget _buildCategory(BuildContext context, WidgetCategory category, int categoryIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 12),
          child: Text(
            category.name,
            style: GoogleFonts.manrope(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ).animate().fadeIn(
              duration: 300.ms,
              delay: Duration(milliseconds: 100 * categoryIndex),
            ),
        ...category.widgets.asMap().entries.map((entry) {
          final index = entry.key;
          final widget = entry.value;
          return _WidgetListItem(
            item: widget,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => widget.page),
            ),
          ).animate().fadeIn(
                duration: 300.ms,
                delay: Duration(milliseconds: 100 * categoryIndex + 50 * index),
              );
        }),
      ],
    );
  }
}

class _WidgetListItem extends StatelessWidget {
  final WidgetItem item;
  final VoidCallback onTap;

  const _WidgetListItem({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                color: item.color,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: GoogleFonts.manrope(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.description,
                    style: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.textSecondary.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class WidgetCategory {
  final String name;
  final List<WidgetItem> widgets;

  WidgetCategory({required this.name, required this.widgets});
}

class WidgetItem {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final Widget page;

  WidgetItem({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.page,
  });
}

// Alert Demo Page wrapper
class AlertDemoPage extends StatelessWidget {
  const AlertDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Alert', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAlertButton(context, 'Success Alert', AppColors.success, Icons.check_circle_rounded, AlertType.success),
              const SizedBox(height: 12),
              _buildAlertButton(context, 'Error Alert', AppColors.error, Icons.error_rounded, AlertType.error),
              const SizedBox(height: 12),
              _buildAlertButton(context, 'Warning Alert', AppColors.warning, Icons.warning_rounded, AlertType.warning),
              const SizedBox(height: 12),
              _buildAlertButton(context, 'Info Alert', AppColors.primary, Icons.info_rounded, AlertType.info),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlertButton(BuildContext context, String label, Color color, IconData icon, AlertType type) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        icon: Icon(icon),
        label: Text(label, style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => GreatAlert(
              title: '$label Example',
              message: 'This is a ${type.name} alert dialog showcasing the GreatAlert widget.',
              type: type,
              icon: icon,
              buttons: [
                AlertButton(label: 'Cancel'),
                AlertButton(label: 'OK', onPressed: () {}),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Bottom Sheet Demo Page wrapper
class BottomSheetDemoPage extends StatelessWidget {
  const BottomSheetDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bottom Sheet', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.swipe_up_rounded, size: 48, color: AppColors.primary),
            ),
            const SizedBox(height: 24),
            Text(
              'Bottom Sheet',
              style: GoogleFonts.manrope(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the button to show bottom sheet',
              style: GoogleFonts.manrope(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              icon: const Icon(Icons.vertical_align_bottom_rounded),
              label: Text('Show Bottom Sheet', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (_) => const GreatBottomSheetDemo(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
