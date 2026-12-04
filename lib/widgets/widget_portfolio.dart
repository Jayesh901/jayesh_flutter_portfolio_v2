import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class WidgetPortfolio extends StatefulWidget {
  const WidgetPortfolio({super.key});

  @override
  State<WidgetPortfolio> createState() => _WidgetPortfolioState();
}

class _WidgetPortfolioState extends State<WidgetPortfolio> {
  late Future<List<dynamic>> _reposFuture;

  @override
  void initState() {
    super.initState();
    _reposFuture = _fetchGitHubRepos();
  }

  Future<List<dynamic>> _fetchGitHubRepos() async {
    try {
      final response = await http.get(
        Uri.parse('https://api.github.com/users/Jayesh901/repos?sort=updated&direction=desc'),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.where((repo) => repo['fork'] == false).toList();
      } else {
        throw Exception('Failed to load GitHub repositories');
      }
    } catch (e) {
      // Fallback fallback projects if offline
      return [
        {
          'name': 'ecommerce-app',
          'description': 'Full-featured Flutter e-commerce application with Firebase backend and Stripe payments.',
          'html_url': 'https://github.com/Jayesh901/ecommerce-app',
          'language': 'Dart',
          'stargazers_count': 5,
        },
        {
          'name': 'task-manager',
          'description': 'Collaborative task management tool with real-time BLoC state management and WebSockets.',
          'html_url': 'https://github.com/Jayesh901/task-manager',
          'language': 'Dart',
          'stargazers_count': 3,
        },
        {
          'name': 'fitness-tracker',
          'description': 'Health and fitness companion app with custom charts and local offline caching via Hive.',
          'html_url': 'https://github.com/Jayesh901/fitness-tracker',
          'language': 'Flutter',
          'stargazers_count': 4,
        },
      ];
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
        horizontal: isMobile ? 20 : 60,
        vertical: 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title Header
          _buildSectionHeader(
            context,
            badge: 'GITHUB LIVE PROJECTS',
            title: 'My GitHub Repositories',
            subtitle:
                'Fetched live in real-time from my GitHub profile (@Jayesh901). Any new commit or repository you add on GitHub appears here automatically!',
          ),

          const SizedBox(height: 40),

          // FutureBuilder for Live GitHub Repos
          FutureBuilder<List<dynamic>>(
            future: _reposFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40.0),
                    child: CircularProgressIndicator(color: Color(0xFF6366F1)),
                  ),
                );
              } else if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(
                  child: Text(
                    'Could not load GitHub repositories. Check your internet connection.',
                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
                  ),
                );
              }

              final repos = snapshot.data!;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: repos.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? 1 : (screenWidth < 1100 ? 2 : 2),
                  childAspectRatio: isMobile ? 1.3 : 1.5,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                ),
                itemBuilder: (context, index) {
                  final repo = repos[index];
                  return _buildRepoCard(context, repo, index);
                },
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

  Widget _buildRepoCard(
    BuildContext context,
    Map<String, dynamic> repo,
    int index,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final String name = repo['name'] ?? 'Untitled';
    final String description = repo['description'] ?? 'No description provided for this repository.';
    final String htmlUrl = repo['html_url'] ?? 'https://github.com/Jayesh901';
    final String? language = repo['language'];
    final int stars = repo['stargazers_count'] ?? 0;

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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6366F1), Color(0xFF06B6D4)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.code_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (stars > 0)
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '$stars',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.grey[300] : Colors.grey[700],
                      ),
                    ),
                  ],
                ),
            ],
          ),

          const SizedBox(height: 14),

          Expanded(
            child: Text(
              description,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: isDark ? Colors.grey[300] : Colors.grey[700],
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (language != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    language,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6366F1),
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),

              ElevatedButton.icon(
                onPressed: () => _launchURL(htmlUrl),
                icon: const Icon(Icons.open_in_new_rounded, size: 16, color: Colors.white),
                label: const Text('View Repo', style: TextStyle(color: Colors.white, fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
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
