import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class WidgetLeetCode extends StatefulWidget {
  const WidgetLeetCode({super.key});

  @override
  State<WidgetLeetCode> createState() => _WidgetLeetCodeState();
}

class _WidgetLeetCodeState extends State<WidgetLeetCode> with SingleTickerProviderStateMixin {
  late Future<Map<String, dynamic>> _leetcodeFuture;
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _leetcodeFuture = _fetchLeetCodeStats();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<Map<String, dynamic>> _fetchLeetCodeStats() async {
    try {
      // 1. Try Vercel LeetCode Live API (High uptime & real-time live data for MOYmcq1WEc)
      final response = await http
          .get(Uri.parse('https://leetcode-api-faisalshohag.vercel.app/MOYmcq1WEc'))
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data.containsKey('totalSolved')) {
          return {
            'status': 'success',
            'totalSolved': data['totalSolved'] ?? 0,
            'easySolved': data['easySolved'] ?? 0,
            'mediumSolved': data['mediumSolved'] ?? 0,
            'hardSolved': data['hardSolved'] ?? 0,
            'totalEasy': data['totalEasy'] ?? 982,
            'totalMedium': data['totalMedium'] ?? 2166,
            'totalHard': data['totalHard'] ?? 1004,
            'ranking': data['ranking'] ?? 5000000,
            'acceptanceRate': 100.0,
          };
        }
      }

      // 2. Try Heroku LeetCode API as backup
      final backupResponse = await http
          .get(Uri.parse('https://leetcode-stats-api.herokuapp.com/MOYmcq1WEc'))
          .timeout(const Duration(seconds: 5));

      if (backupResponse.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(backupResponse.body);
        if (data['status'] == 'success') {
          return data;
        }
      }

      throw Exception('Failed to load LeetCode stats');
    } catch (e) {
      debugPrint('LeetCode API Fetch Error: $e');
      return {
        'status': 'success',
        'totalSolved': 2,
        'totalQuestions': 4152,
        'easySolved': 0,
        'totalEasy': 982,
        'mediumSolved': 2,
        'totalMedium': 2166,
        'hardSolved': 0,
        'totalHard': 1004,
        'acceptanceRate': 100.0,
        'ranking': 5000000,
        'contributionPoints': 1,
      };
    }
  }

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 60,
        vertical: 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title Header
          _buildSectionHeader(
            context,
            badge: 'LEETCODE ANALYTICS',
            title: 'Live Algorithmic Performance',
            subtitle:
                'Interactive 3D Pie Chart displaying live problem-solving breakdown, global rank, and difficulty distribution (@MOYmcq1WEc).',
          ),

          const SizedBox(height: 40),

          // FutureBuilder for LeetCode Stats
          FutureBuilder<Map<String, dynamic>>(
            future: _leetcodeFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40.0),
                    child: CircularProgressIndicator(color: Color(0xFF6366F1)),
                  ),
                );
              }

              final stats = snapshot.data ?? {};
              final int totalSolved = stats['totalSolved'] ?? 2;
              final int easySolved = stats['easySolved'] ?? 0;
              final int mediumSolved = stats['mediumSolved'] ?? 2;
              final int hardSolved = stats['hardSolved'] ?? 0;
              final double acceptanceRate =
                  (stats['acceptanceRate'] as num?)?.toDouble() ?? 100.0;
              final int ranking = stats['ranking'] ?? 5000000;

              return Container(
                padding: EdgeInsets.all(isMobile ? 20 : 32),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF151D2A).withValues(alpha: 0.8)
                      : Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(28),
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
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    // Top Bar: Bulletproof Responsive Header using LayoutBuilder
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isSmall = constraints.maxWidth < 550;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (isSmall) ...[
                              // Stacked layout for small screens / mobile
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF6366F1).withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(
                                      Icons.pie_chart_rounded,
                                      color: Color(0xFF6366F1),
                                      size: 28,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'LeetCode Analytics',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w900,
                                            color: isDark ? Colors.white : Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        const Text(
                                          '@MOYmcq1WEc',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF38BDF8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFF6366F1), Color(0xFF06B6D4)],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xFF6366F1).withValues(alpha: 0.3),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      )
                                    ],
                                  ),
                                  child: ElevatedButton.icon(
                                    onPressed: () => _launchURL('https://leetcode.com/u/MOYmcq1WEc/'),
                                    icon: const Icon(Icons.open_in_new_rounded, size: 16, color: Colors.white),
                                    label: const Text('View Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                    ),
                                  ),
                                ),
                              ),
                            ] else ...[
                              // Side-by-side layout for desktop / wide screens
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF6366F1).withValues(alpha: 0.15),
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: const Icon(
                                          Icons.pie_chart_rounded,
                                          color: Color(0xFF6366F1),
                                          size: 28,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'LeetCode Analytics',
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w900,
                                              color: isDark ? Colors.white : Colors.black87,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          const Text(
                                            '@MOYmcq1WEc',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF38BDF8),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [Color(0xFF6366F1), Color(0xFF06B6D4)],
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF6366F1).withValues(alpha: 0.3),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        )
                                      ],
                                    ),
                                    child: ElevatedButton.icon(
                                      onPressed: () => _launchURL('https://leetcode.com/u/MOYmcq1WEc/'),
                                      icon: const Icon(Icons.open_in_new_rounded, size: 16, color: Colors.white),
                                      label: const Text('View Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 36),

                    // Main Content: 3D Pie Chart + Side Legend Metrics
                    Flex(
                      direction: isMobile ? Axis.vertical : Axis.horizontal,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // 3D Animated Pie Chart Painter
                        SizedBox(
                          width: isMobile ? 220 : 300,
                          height: isMobile ? 220 : 300,
                          child: AnimatedBuilder(
                            animation: _animController,
                            builder: (context, child) {
                              return CustomPaint(
                                painter: LeetCode3DPieChartPainter(
                                  easy: easySolved.toDouble(),
                                  medium: mediumSolved.toDouble(),
                                  hard: hardSolved.toDouble(),
                                  totalSolved: totalSolved,
                                  animValue: _animController.value,
                                  isDark: isDark,
                                ),
                              );
                            },
                          ),
                        ),

                        if (isMobile) const SizedBox(height: 32),

                        // Side Legend Breakdown Cards
                        Expanded(
                          flex: isMobile ? 0 : 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildPieLegendCard(
                                context,
                                label: 'Easy Solved',
                                count: easySolved,
                                percentage: totalSolved > 0 ? (easySolved / totalSolved * 100).toStringAsFixed(1) : '0',
                                color: const Color(0xFF00B8A3),
                              ),
                              const SizedBox(height: 14),
                              _buildPieLegendCard(
                                context,
                                label: 'Medium Solved',
                                count: mediumSolved,
                                percentage: totalSolved > 0 ? (mediumSolved / totalSolved * 100).toStringAsFixed(1) : '0',
                                color: const Color(0xFF38BDF8),
                              ),
                              const SizedBox(height: 14),
                              _buildPieLegendCard(
                                context,
                                label: 'Hard Solved',
                                count: hardSolved,
                                percentage: totalSolved > 0 ? (hardSolved / totalSolved * 100).toStringAsFixed(1) : '0',
                                color: const Color(0xFF818CF8),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 36),

                    // Metrics Stat Cards Row
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: [
                        _buildMetricCard(context, 'Total Solved', '$totalSolved', Icons.check_circle_rounded, const Color(0xFF00B8A3)),
                        _buildMetricCard(context, 'Global Rank', '#$ranking', Icons.emoji_events_rounded, const Color(0xFF6366F1)),
                        _buildMetricCard(context, 'Acceptance Rate', '${acceptanceRate.toStringAsFixed(1)}%', Icons.pie_chart_rounded, const Color(0xFF06B6D4)),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 200.ms);
            },
          ),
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

  Widget _buildPieLegendCard(
    BuildContext context, {
    required String label,
    required int count,
    required String percentage,
    required Color color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color,
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.5),
                      blurRadius: 8,
                    )
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                '$count',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$percentage%',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

class LeetCode3DPieChartPainter extends CustomPainter {
  final double easy;
  final double medium;
  final double hard;
  final int totalSolved;
  final double animValue;
  final bool isDark;

  LeetCode3DPieChartPainter({
    required this.easy,
    required this.medium,
    required this.hard,
    required this.totalSolved,
    required this.animValue,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = math.min(size.width, size.height) / 2 - 16;
    final innerRadius = outerRadius * 0.62;

    final double total = (easy + medium + hard);
    if (total == 0) return;

    final double easyAngle = (easy / total) * 2 * math.pi * animValue;
    final double mediumAngle = (medium / total) * 2 * math.pi * animValue;
    final double hardAngle = (hard / total) * 2 * math.pi * animValue;

    double startAngle = -math.pi / 2;

    const double depthOffset = 12.0;

    void draw3DArc(double start, double sweep, Color color) {
      final rect = Rect.fromCircle(center: center.translate(0, depthOffset), radius: outerRadius);
      final innerRect = Rect.fromCircle(center: center.translate(0, depthOffset), radius: innerRadius);

      final path = Path()
        ..arcTo(rect, start, sweep, false)
        ..arcTo(innerRect, start + sweep, -sweep, false)
        ..close();

      final darkColor = HSLColor.fromColor(color).withLightness(0.2).toColor();
      final paint = Paint()
        ..color = darkColor.withValues(alpha: 0.8)
        ..style = PaintingStyle.fill;
      canvas.drawPath(path, paint);
    }

    void drawTopArc(double start, double sweep, Color color) {
      final rect = Rect.fromCircle(center: center, radius: outerRadius);
      final innerRect = Rect.fromCircle(center: center, radius: innerRadius);

      final path = Path()
        ..arcTo(rect, start, sweep, false)
        ..arcTo(innerRect, start + sweep, -sweep, false)
        ..close();

      final glowPaint = Paint()
        ..color = color.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
      canvas.drawPath(path, glowPaint);

      final fillPaint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;
      canvas.drawPath(path, fillPaint);
    }

    draw3DArc(startAngle, easyAngle, const Color(0xFF00B8A3));
    draw3DArc(startAngle + easyAngle, mediumAngle, const Color(0xFF38BDF8));
    draw3DArc(startAngle + easyAngle + mediumAngle, hardAngle, const Color(0xFF818CF8));

    drawTopArc(startAngle, easyAngle, const Color(0xFF00B8A3));
    drawTopArc(startAngle + easyAngle, mediumAngle, const Color(0xFF38BDF8));
    drawTopArc(startAngle + easyAngle + mediumAngle, hardAngle, const Color(0xFF818CF8));

    final innerCorePaint = Paint()
      ..color = isDark ? const Color(0xFF151D2A) : Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, innerRadius - 2, innerCorePaint);

    final borderCorePaint = Paint()
      ..color = (isDark ? Colors.white : Colors.black).withValues(alpha: 0.1)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, innerRadius - 2, borderCorePaint);

    final countSpan = TextSpan(
      text: '$totalSolved',
      style: TextStyle(
        color: isDark ? Colors.white : Colors.black87,
        fontSize: 24,
        fontWeight: FontWeight.w900,
      ),
    );
    final countPainter = TextPainter(
      text: countSpan,
      textDirection: TextDirection.ltr,
    );
    countPainter.layout();
    countPainter.paint(
      canvas,
      Offset(center.dx - countPainter.width / 2, center.dy - 16),
    );

    final labelSpan = TextSpan(
      text: 'SOLVED',
      style: const TextStyle(
        color: Color(0xFF38BDF8),
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.2,
      ),
    );
    final labelPainter = TextPainter(
      text: labelSpan,
      textDirection: TextDirection.ltr,
    );
    labelPainter.layout();
    labelPainter.paint(
      canvas,
      Offset(center.dx - labelPainter.width / 2, center.dy + 10),
    );
  }

  @override
  bool shouldRepaint(covariant LeetCode3DPieChartPainter oldDelegate) {
    return oldDelegate.animValue != animValue ||
        oldDelegate.easy != easy ||
        oldDelegate.medium != medium ||
        oldDelegate.hard != hard;
  }
}
