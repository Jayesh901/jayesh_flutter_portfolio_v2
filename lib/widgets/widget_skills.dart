import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WidgetSkills extends StatelessWidget {
  WidgetSkills({super.key});

  final List<Map<String, dynamic>> skills = [
    {
      'name': 'Flutter & Dart',
      'level': 95,
      'category': 'Mobile & Web',
      'icon': Icons.flutter_dash_rounded,
      'color': const Color(0xFF02569B),
    },
    {
      'name': 'State Management (BLoC / Provider)',
      'level': 92,
      'category': 'Architecture',
      'icon': Icons.account_tree_rounded,
      'color': const Color(0xFF6366F1),
    },
    {
      'name': 'Firebase & Firestore',
      'level': 88,
      'category': 'Backend Services',
      'icon': Icons.local_fire_department_rounded,
      'color': const Color(0xFFFFCA28),
    },
    {
      'name': 'RESTful APIs & WebSockets',
      'level': 90,
      'category': 'Networking',
      'icon': Icons.api_rounded,
      'color': const Color(0xFF22D3EE),
    },
    {
      'name': 'Clean Architecture & SOLID',
      'level': 85,
      'category': 'Engineering Principles',
      'icon': Icons.architecture_rounded,
      'color': const Color(0xFF10B981),
    },
    {
      'name': 'UI/UX & Custom Animations',
      'level': 88,
      'category': 'Design System',
      'icon': Icons.auto_awesome_rounded,
      'color': const Color(0xFFEC4899),
    },
    {
      'name': 'Git, GitHub & CI/CD',
      'level': 87,
      'category': 'DevOps & Tools',
      'icon': Icons.terminal_rounded,
      'color': const Color(0xFFF97316),
    },
    {
      'name': 'Unit & Integration Testing',
      'level': 78,
      'category': 'Quality Assurance',
      'icon': Icons.fact_check_rounded,
      'color': const Color(0xFFA855F7),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          _buildSectionHeader(
            context,
            badge: 'TECHNICAL SKILLS',
            title: 'Tech Stack & Core Competencies',
            subtitle:
                'Hands-on expertise in building production-ready mobile applications with modern software practices.',
          ),

          const SizedBox(height: 40),

          // Skill Cards Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: skills.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : (screenWidth < 1100 ? 2 : 2),
              childAspectRatio: isMobile ? 2.8 : 3.2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemBuilder: (context, index) {
              final skill = skills[index];
              return _buildSkillCard(context, skill, index);
            },
          ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String badge,
    required String title,
    required String subtitle,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF6366F1).withValues(alpha: 0.2),
                const Color(0xFF06B6D4).withValues(alpha: 0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            badge,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Color(0xFF6366F1),
              letterSpacing: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : Colors.black87,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Text(
            subtitle,
            style: TextStyle(
              fontSize: 16,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillCard(BuildContext context, Map<String, dynamic> skill, int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final int level = skill['level'];
    final Color color = skill['color'];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF151D2A).withValues(alpha: 0.8)
            : Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(skill['icon'], color: color, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      skill['name'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      skill['category'],
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$level%',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Gradient Progress Bar
          Stack(
            children: [
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.grey[200],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              FractionallySizedBox(
                widthFactor: level / 100,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withValues(alpha: 0.7)],
                    ),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.4),
                        blurRadius: 8,
                      )
                    ],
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
