import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../main.dart';

class WidgetNavigation extends StatefulWidget {
  final Function(int)? onNavSelected;
  const WidgetNavigation({super.key, this.onNavSelected});

  @override
  State<WidgetNavigation> createState() => _WidgetNavigationState();
}

class _WidgetNavigationState extends State<WidgetNavigation> {
  final List<String> _navItems = [
    'Home',
    'About',
    'Skills',
    'LeetCode',
    'Experience',
    'Portfolio',
    'Contact',
  ];

  int _currentIndex = 0;

  void _scrollToSection(int index) {
    setState(() {
      _currentIndex = index;
    });
    widget.onNavSelected?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 24,
        vertical: 12,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF151D2A).withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.black.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.4)
                : Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo with Gradient Text
          GestureDetector(
            onTap: () => _scrollToSection(0),
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF22D3EE)],
              ).createShader(bounds),
              child: const Text(
                'Jayesh.dev',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
            ),
          ).animate().fadeIn(duration: 400.ms),

          // Desktop Nav Items
          if (!isMobile)
            Row(
              children: List.generate(_navItems.length, (index) {
                final isSelected = _currentIndex == index;
                return GestureDetector(
                  onTap: () => _scrollToSection(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF06B6D4)],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _navItems[index],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w600,
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.grey[300] : Colors.grey[700]),
                      ),
                    ),
                  ),
                );
              }),
            ),

          // Theme Toggle Button
          Row(
            children: [
              IconButton(
                onPressed: () {
                  MyApp.of(context)?.toggleTheme();
                },
                tooltip: 'Toggle Theme',
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    key: ValueKey(isDark),
                    color: isDark ? const Color(0xFFFBBF24) : const Color(0xFF6366F1),
                  ),
                ),
              ),

              // Mobile Menu Dropdown Button
              if (isMobile)
                PopupMenuButton<int>(
                  icon: Icon(
                    Icons.menu_rounded,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  color: isDark ? const Color(0xFF1E293B) : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  onSelected: _scrollToSection,
                  itemBuilder: (context) => List.generate(
                    _navItems.length,
                    (index) => PopupMenuItem(
                      value: index,
                      child: Text(
                        _navItems[index],
                        style: TextStyle(
                          fontWeight: _currentIndex == index
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: _currentIndex == index
                              ? const Color(0xFF6366F1)
                              : null,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
