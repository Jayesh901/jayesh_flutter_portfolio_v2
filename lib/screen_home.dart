import 'package:flutter/material.dart';
import 'widgets/widget_navigation.dart';
import 'widgets/widget_hero.dart';
import 'widgets/widget_about.dart';
import 'widgets/widget_skills.dart';
import 'widgets/widget_leetcode.dart';
import 'widgets/widget_experience.dart';
import 'widgets/widget_portfolio.dart';
import 'widgets/widget_contact.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(7, (_) => GlobalKey());

  void _scrollToSection(int index) {
    if (index >= 0 && index < _sectionKeys.length) {
      final key = _sectionKeys[index];
      final context = key.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Background Color
          Positioned.fill(
            child: Container(
              color: isDark ? const Color(0xFF0B0F17) : const Color(0xFFF8FAFC),
            ),
          ),
          // Ambient Glow Background Orbs
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (isDark ? const Color(0xFF6366F1) : const Color(0xFF818CF8))
                    .withValues(alpha: 0.12),
              ),
            ),
          ),
          Positioned(
            top: 600,
            right: -100,
            child: Container(
              width: 450,
              height: 450,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (isDark ? const Color(0xFF22D3EE) : const Color(0xFF06B6D4))
                    .withValues(alpha: 0.10),
              ),
            ),
          ),

          // Main Scrollable Content
          SafeArea(
            child: Column(
              children: [
                WidgetNavigation(
                  onNavSelected: _scrollToSection,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      children: [
                        WidgetHero(
                          key: _sectionKeys[0],
                          onExploreTap: () => _scrollToSection(5),
                          onContactTap: () => _scrollToSection(6),
                        ),
                        WidgetAbout(key: _sectionKeys[1]),
                        WidgetSkills(key: _sectionKeys[2]),
                        WidgetLeetCode(key: _sectionKeys[3]),
                        WidgetExperience(key: _sectionKeys[4]),
                        WidgetPortfolio(key: _sectionKeys[5]),
                        WidgetContact(key: _sectionKeys[6]),
                        _buildFooter(context, isDark),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF080C14) : const Color(0xFFEDF2F7),
        border: Border(
          top: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.06),
          ),
        ),
      ),
      child: Center(
        child: Text(
          '© ${DateTime.now().year} Jayesh Kamble. Crafted with Flutter ❤️',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
      ),
    );
  }
}
