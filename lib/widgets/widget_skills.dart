import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WidgetSkills extends StatefulWidget {
  const WidgetSkills({super.key});

  @override
  State<WidgetSkills> createState() => _WidgetSkillsState();
}

class _WidgetSkillsState extends State<WidgetSkills> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  int _selectedSkillIndex = 0;
  int _autoTourIndex = 0;
  int? _jumpingNodeIndex;
  Timer? _autoTourTimer;
  Timer? _interactionPauseTimer;
  bool _isUserInteracting = false;

  // 3D Rotation Angles for Drag Interaction
  double _rotationAngleX = 0.2;
  double _rotationAngleY = 0.0;
  double _dragStartX = 0.0;
  double _dragStartY = 0.0;

  final List<Map<String, dynamic>> skills = [
    {
      'name': 'Flutter & Dart',
      'level': 95,
      'category': 'Mobile & Cross-Platform',
      'description': 'Expert in building high-performance, beautiful applications for Android, iOS, and Web with custom widgets and state management.',
      'icon': Icons.flutter_dash_rounded,
      'color': const Color(0xFF02569B),
    },
    {
      'name': 'State Management (BLoC)',
      'level': 92,
      'category': 'Architecture',
      'description': 'Deep mastery of BLoC/Cubit, Provider, and Riverpod patterns for predictable and testable state handling.',
      'icon': Icons.account_tree_rounded,
      'color': const Color(0xFF6366F1),
    },
    {
      'name': 'Firebase & Firestore',
      'level': 88,
      'category': 'Backend Services',
      'description': 'Real-time database synchronization, Cloud Functions, Authentication, Cloud Storage, and security rules.',
      'icon': Icons.local_fire_department_rounded,
      'color': const Color(0xFFFFCA28),
    },
    {
      'name': 'REST APIs & WebSockets',
      'level': 90,
      'category': 'Networking',
      'description': 'Seamless HTTP integration, Dio interceptors, JSON serialization, and real-time WebSocket data streams.',
      'icon': Icons.api_rounded,
      'color': const Color(0xFF22D3EE),
    },
    {
      'name': 'Clean Architecture',
      'level': 85,
      'category': 'Engineering Principles',
      'description': 'Domain-driven design separating Presentation, Domain, and Data layers for maintainable enterprise code.',
      'icon': Icons.architecture_rounded,
      'color': const Color(0xFF10B981),
    },
    {
      'name': 'UI/UX Animations',
      'level': 88,
      'category': 'Design System',
      'description': 'Creating engaging, smooth transitions, custom painters, and delightful physics-based animations.',
      'icon': Icons.auto_awesome_rounded,
      'color': const Color(0xFFEC4899),
    },
    {
      'name': 'Git & CI/CD',
      'level': 87,
      'category': 'DevOps & Tools',
      'description': 'Version control workflows, GitHub Actions pipelines, automated builds, and deployment management.',
      'icon': Icons.terminal_rounded,
      'color': const Color(0xFFF97316),
    },
    {
      'name': 'Testing & QA',
      'level': 78,
      'category': 'Quality Assurance',
      'description': 'Writing robust Unit tests, Widget tests, and Integration test suites to guarantee zero-bug releases.',
      'icon': Icons.fact_check_rounded,
      'color': const Color(0xFFA855F7),
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    // Automated Tour: Every 2 seconds, jump to the next node and show its description
    _autoTourTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted && !_isUserInteracting) {
        setState(() {
          _autoTourIndex = (_autoTourIndex + 1) % skills.length;
          _selectedSkillIndex = _autoTourIndex;
          _jumpingNodeIndex = _autoTourIndex;
        });
        // Reset jump after 600ms
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted && !_isUserInteracting) {
            setState(() {
              _jumpingNodeIndex = null;
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _autoTourTimer?.cancel();
    _interactionPauseTimer?.cancel();
    super.dispose();
  }

  void _onUserInteraction(int clickedIndex) {
    setState(() {
      _isUserInteracting = true;
      _autoTourIndex = clickedIndex;
      _selectedSkillIndex = clickedIndex;
      _jumpingNodeIndex = clickedIndex;
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        setState(() {
          _jumpingNodeIndex = null;
        });
      }
    });

    // Resume auto tour after 8 seconds of inactivity
    _interactionPauseTimer?.cancel();
    _interactionPauseTimer = Timer(const Duration(seconds: 8), () {
      if (mounted) {
        setState(() {
          _isUserInteracting = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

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
            badge: 'MY SKILLS',
            title: 'Tech Cosmos & Neural Web',
            subtitle: 'Automatically cycles through all 8 skills every 2 seconds with live description updates! Tap any node to inspect manually.',
          ),

          const SizedBox(height: 40),

          // Split Layout: Left = 3D Sphere, Right = Side Inspector Panel
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Left: 3D Cosmograph Canvas Container
              Expanded(
                flex: isMobile ? 0 : 6,
                child: Container(
                  height: isMobile ? 420 : 520,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF151D2A).withValues(alpha: 0.9)
                        : Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : Colors.black.withValues(alpha: 0.08),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black.withValues(alpha: 0.4)
                            : Colors.black.withValues(alpha: 0.06),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: GestureDetector(
                      onPanStart: (details) {
                        setState(() {
                          _isUserInteracting = true;
                          _dragStartX = details.localPosition.dx;
                          _dragStartY = details.localPosition.dy;
                        });
                      },
                      onPanUpdate: (details) {
                        setState(() {
                          _rotationAngleY += (details.localPosition.dx - _dragStartX) * 0.008;
                          _rotationAngleX -= (details.localPosition.dy - _dragStartY) * 0.008;
                          _dragStartX = details.localPosition.dx;
                          _dragStartY = details.localPosition.dy;
                        });
                      },
                      onTapUp: (details) {
                        final RenderBox box = context.findRenderObject() as RenderBox;
                        final localPos = box.globalToLocal(details.globalPosition);
                        _handleNodeTap(localPos, box.size);
                      },
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, child) {
                                _rotationAngleY += 0.003;
                                return CustomPaint(
                                  painter: Cosmograph3DPainter(
                                    rotationX: _rotationAngleX,
                                    rotationY: _rotationAngleY,
                                    skills: skills,
                                    selectedIndex: _selectedSkillIndex,
                                    jumpingIndex: _jumpingNodeIndex,
                                    isDark: isDark,
                                  ),
                                );
                              },
                            ),
                          ),
                          Positioned(
                            top: 16,
                            left: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _isUserInteracting ? Icons.pause_rounded : Icons.auto_awesome_rounded,
                                    size: 14,
                                    color: const Color(0xFF22D3EE),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _isUserInteracting ? 'Manual Mode (Tour paused)' : 'Auto-Tour Active (Jumping every 2s)',
                                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              if (!isMobile) const SizedBox(width: 32),
              if (isMobile) const SizedBox(height: 24),

              // Right: Side Detail Panel
              Expanded(
                flex: isMobile ? 0 : 5,
                child: Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF151D2A).withValues(alpha: 0.9)
                        : Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: skills[_selectedSkillIndex]['color'].withValues(alpha: 0.5),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: skills[_selectedSkillIndex]['color'].withValues(alpha: 0.2),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: skills[_selectedSkillIndex]['color'].withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              skills[_selectedSkillIndex]['icon'],
                              color: skills[_selectedSkillIndex]['color'],
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  skills[_selectedSkillIndex]['name'],
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    color: isDark ? Colors.white : Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  skills[_selectedSkillIndex]['category'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? const Color(0xFF38BDF8) : const Color(0xFF0284C7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        skills[_selectedSkillIndex]['description'],
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.6,
                          color: isDark ? Colors.grey[300] : Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Proficiency Mastery',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                          Text(
                            '${skills[_selectedSkillIndex]['level']}%',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: skills[_selectedSkillIndex]['color'],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Stack(
                        children: [
                          Container(
                            height: 10,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey[200],
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          FractionallySizedBox(
                            widthFactor: skills[_selectedSkillIndex]['level'] / 100,
                            child: Container(
                              height: 10,
                              decoration: BoxDecoration(
                                color: skills[_selectedSkillIndex]['color'],
                                borderRadius: BorderRadius.circular(5),
                                boxShadow: [
                                  BoxShadow(
                                    color: skills[_selectedSkillIndex]['color'].withValues(alpha: 0.5),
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
                ).animate(key: ValueKey(_selectedSkillIndex)).fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleNodeTap(Offset localPos, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final double radius = math.min(size.width, size.height) * 0.43;

    final List<Map<String, dynamic>> nodes = [];
    for (int i = 0; i < skills.length; i++) {
      final double phi = math.acos(-1.0 + (2.0 * i) / skills.length);
      final double theta = math.sqrt(skills.length * math.pi) * phi;

      final double x = radius * math.sin(phi) * math.cos(theta);
      final double y = radius * math.sin(phi) * math.sin(theta);
      final double z = radius * math.cos(phi);

      final cosY = math.cos(_rotationAngleY);
      final sinY = math.sin(_rotationAngleY);
      final x1 = x * cosY + z * sinY;
      final z1 = -x * sinY + z * cosY;

      final cosX = math.cos(_rotationAngleX);
      final sinX = math.sin(_rotationAngleX);
      final y2 = y * cosX - z1 * sinX;
      final z2 = y * sinX + z1 * cosX;

      final projectedX = center.dx + x1;
      final projectedY = center.dy + y2;

      nodes.add({
        'index': i,
        'pos': Offset(projectedX, projectedY),
        'z': z2,
      });
    }

    nodes.sort((a, b) => (b['z'] as double).compareTo(a['z'] as double));

    int? clickedIndex;
    for (var node in nodes) {
      final pos = node['pos'] as Offset;
      final distance = (localPos - pos).distance;
      if (distance < 75) {
        clickedIndex = node['index'];
        break;
      }
    }

    if (clickedIndex != null) {
      _onUserInteraction(clickedIndex);
    }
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
}

class Cosmograph3DPainter extends CustomPainter {
  final double rotationX;
  final double rotationY;
  final List<Map<String, dynamic>> skills;
  final int selectedIndex;
  final int? jumpingIndex;
  final bool isDark;

  Cosmograph3DPainter({
    required this.rotationX,
    required this.rotationY,
    required this.skills,
    required this.selectedIndex,
    required this.jumpingIndex,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final double radius = math.min(size.width, size.height) * 0.43;

    final paintLine = Paint()
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final List<Map<String, dynamic>> projectedNodes = [];

    for (int i = 0; i < skills.length; i++) {
      final double phi = math.acos(-1.0 + (2.0 * i) / skills.length);
      final double theta = math.sqrt(skills.length * math.pi) * phi;

      final double x = radius * math.sin(phi) * math.cos(theta);
      final double y = radius * math.sin(phi) * math.sin(theta);
      final double z = radius * math.cos(phi);

      final cosY = math.cos(rotationY);
      final sinY = math.sin(rotationY);
      final x1 = x * cosY + z * sinY;
      final z1 = -x * sinY + z * cosY;

      final cosX = math.cos(rotationX);
      final sinX = math.sin(rotationX);
      final y2 = y * cosX - z1 * sinX;
      final z2 = y * sinX + z1 * cosX;

      final bool isJumping = jumpingIndex == i;
      final double jumpOffset = isJumping ? -18.0 : 0.0;

      final projectedX = center.dx + x1;
      final projectedY = center.dy + y2 + jumpOffset;

      projectedNodes.add({
        'pos': Offset(projectedX, projectedY),
        'z': z2,
        'index': i,
        'skill': skills[i],
        'isJumping': isJumping,
      });
    }

    projectedNodes.sort((a, b) => (a['z'] as double).compareTo(b['z'] as double));

    for (int i = 0; i < projectedNodes.length; i++) {
      for (int j = i + 1; j < projectedNodes.length; j++) {
        final p1 = projectedNodes[i]['pos'] as Offset;
        final p2 = projectedNodes[j]['pos'] as Offset;
        final dist = (p1 - p2).distance;

        if (dist < size.width * 0.45) {
          final avgZ = ((projectedNodes[i]['z'] + projectedNodes[j]['z']) / 2);
          final depthAlpha = ((avgZ + radius) / (2 * radius)).clamp(0.15, 0.5);
          paintLine.color = projectedNodes[i]['skill']['color'].withValues(alpha: depthAlpha);
          canvas.drawLine(p1, p2, paintLine);
        }
      }
    }

    for (var node in projectedNodes) {
      final pos = node['pos'] as Offset;
      final int i = node['index'];
      final skill = node['skill'];
      final Color color = skill['color'];
      final double z = node['z'];
      final bool isSelected = selectedIndex == i;
      final bool isJumping = node['isJumping'] == true;

      final double depthScale = ((z + radius) / (2 * radius)).clamp(0.7, 1.5) * (isJumping ? 1.25 : 1.0);

      final glowPaint = Paint()
        ..color = color.withValues(alpha: isSelected || isJumping ? 0.9 : 0.12)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, (isSelected || isJumping ? 20 : 6) * depthScale);
      canvas.drawCircle(pos, (isSelected ? 40 : 20) * depthScale, glowPaint);

      final nodePaint = Paint()
        ..color = isDark ? const Color(0xFF1E293B) : Colors.white
        ..style = PaintingStyle.fill;
      canvas.drawCircle(pos, (isSelected ? 32 : 18) * depthScale, nodePaint);

      final borderPaint = Paint()
        ..color = isSelected || isJumping ? color : color.withValues(alpha: 0.4)
        ..strokeWidth = (isSelected || isJumping ? 5.5 : 2.0) * depthScale
        ..style = PaintingStyle.stroke;
      canvas.drawCircle(pos, (isSelected ? 32 : 18) * depthScale, borderPaint);

      final double textAlpha = ((z + radius) / (2 * radius)).clamp(0.4, 1.0);
      final textSpan = TextSpan(
        text: skill['name'],
        style: TextStyle(
          color: (isDark ? Colors.white : Colors.black87).withValues(alpha: textAlpha),
          fontSize: (isSelected ? 14 : 11) * depthScale,
          fontWeight: isSelected || isJumping ? FontWeight.w900 : FontWeight.w700,
        ),
      );
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(pos.dx - textPainter.width / 2, pos.dy + (28 * depthScale)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant Cosmograph3DPainter oldDelegate) {
    return oldDelegate.rotationX != rotationX ||
        oldDelegate.rotationY != rotationY ||
        oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.jumpingIndex != jumpingIndex;
  }
}
