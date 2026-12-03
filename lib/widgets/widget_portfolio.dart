import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class WidgetPortfolio extends StatelessWidget {
  const WidgetPortfolio({super.key});

  final List<Map<String, dynamic>> projects = const [
    {
      'title': 'E-Commerce Ultra',
      'subtitle': 'Full-Featured Mobile Shopping App',
      'description':
          'Comprehensive e-commerce mobile app with real-time product sync, payment gateway integration (Stripe/Razorpay), push notifications, and admin dashboard.',
      'tech': ['Flutter', 'Firebase', 'Provider', 'Stripe'],
      'icon': Icons.shopping_bag_rounded,
      'color': Color(0xFF6366F1),
      'github': 'https://github.com/Jayesh901/ecommerce-app',
      'demo': 'https://demo.ecommerce.app',
    },
    {
      'title': 'TaskFlow Pro',
      'subtitle': 'Collaborative Kanban & Task Management',
      'description':
          'Real-time collaborative project management application featuring drag-and-drop boards, WebSocket sync, live chat, and automated workflow triggers.',
      'tech': ['Flutter', 'BLoC', 'WebSocket', 'Clean Arch'],
      'icon': Icons.assignment_rounded,
      'color': Color(0xFF06B6D4),
      'github': 'https://github.com/Jayesh901/task-manager',
      'demo': 'https://demo.taskmanager.app',
    },
    {
      'title': 'FitPulse Tracker',
      'subtitle': 'AI-Powered Health & Workout Companion',
      'description':
          'Fitness tracking app with personalized workout plans, interactive health charts, offline-first local cache (Hive), and calorie counter.',
      'tech': ['Flutter', 'Hive', 'Custom Charts', 'BLoC'],
      'icon': Icons.fitness_center_rounded,
      'color': Color(0xFF10B981),
      'github': 'https://github.com/Jayesh901/fitness-tracker',
      'demo': 'https://demo.fitnesstracker.app',
    },
    {
      'title': 'CryptoX Live',
      'subtitle': 'Real-Time Cryptocurrency Analytics',
      'description':
          'Crypto portfolio tracking app providing real-time WebSocket market streams, live candlestick charts, price alert triggers, and dark theme UI.',
      'tech': ['Flutter', 'REST API', 'WebSockets', 'Chart UI'],
      'icon': Icons.currency_exchange_rounded,
      'color': Color(0xFFEC4899),
      'github': 'https://github.com/Jayesh901/crypto-tracker',
      'demo': 'https://demo.cryptotracker.app',
    },
  ];

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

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
          // Section Title Header
          _buildSectionHeader(
            context,
            badge: 'PORTFOLIO & PROJECTS',
            title: 'Featured Mobile Applications',
            subtitle:
                'Explore selected mobile applications built with clean code and modern design systems.',
          ),

          const SizedBox(height: 40),

          // Projects Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: projects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : (screenWidth < 1100 ? 2 : 2),
              childAspectRatio: isMobile ? 0.85 : 1.15,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
            ),
            itemBuilder: (context, index) {
              final project = projects[index];
              return _buildProjectCard(context, project, index);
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

  Widget _buildProjectCard(
    BuildContext context,
    Map<String, dynamic> project,
    int index,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final List<String> techList = List<String>.from(project['tech']);
    final Color color = project['color'];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF151D2A).withValues(alpha: 0.8)
            : Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Banner Icon + Title
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withValues(alpha: 0.7)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.4),
                      blurRadius: 12,
                    )
                  ],
                ),
                child: Icon(project['icon'], color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project['title'],
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      project['subtitle'],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? const Color(0xFF38BDF8) : const Color(0xFF0284C7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Description
          Expanded(
            child: Text(
              project['description'],
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: isDark ? Colors.grey[300] : Colors.grey[700],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Tech Chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: techList.map((tech) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tech,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _launchURL(project['github']),
                  icon: const Icon(Icons.code_rounded, size: 18),
                  label: const Text('Source Code'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _launchURL(project['demo']),
                  icon: const Icon(Icons.open_in_new_rounded, size: 18, color: Colors.white),
                  label: const Text('Live Demo', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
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
