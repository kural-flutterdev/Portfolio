// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/utils/app_colors.dart';
import 'package:portfolio/utils/app_urls.dart';
import 'package:portfolio/utils/cursor_provider.dart';
import 'package:portfolio/view/components/cyber_panel.dart';
import 'package:portfolio/view/components/project_case_study.dart';
import 'package:provider/provider.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWeb = width > 1000;
    final isTablet = width > 600 && width <= 1000;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final projects = [
      {
        "id": "expense",
        "title": "Expense Tracker",
        "desc": "Full-stack finance management platform with real-time sync & offline ledger buffering.",
        "icon": FontAwesomeIcons.wallet,
        "url": AppUrls.expenseTracker,
        "tech": ["Flutter", "Firebase", "Provider", "Firestore"],
        "status": "Live App",
        "statusColor": const Color(0xFF10B981),
        "isHero": true,
      },
      {
        "id": "antigravity_remote",
        "title": "Antigravity Remote",
        "desc": "Remote mobile cockpit for Antigravity AI coding sessions over Wi-Fi LAN & USB ADB.",
        "icon": Icons.phonelink_rounded,
        "url": AppUrls.antigravityRemote,
        "tech": ["Flutter", "Node.js", "WebSocket", "Python"],
        "status": "Active",
        "statusColor": const Color(0xFF38BDF8),
        "isHero": true,
      },
      {
        "id": "muscle_metric",
        "title": "MuscleMetric",
        "desc": "Gym workout & fitness progress tracker with PR analytics, exercise logging, and metric tracking.",
        "icon": FontAwesomeIcons.dumbbell,
        "url": AppUrls.muscleMetric,
        "tech": ["Flutter", "Hive DB", "Analytics"],
        "status": "Active",
        "statusColor": const Color(0xFFF43F5E),
        "isHero": false,
      },
      {
        "id": "portfolio",
        "title": "Modern Portfolio",
        "desc": "Responsive web portfolio featuring glassmorphism UI & custom design system.",
        "icon": Icons.web_rounded,
        "url": AppUrls.portfolio,
        "tech": ["Flutter Web", "Glassmorphism"],
        "status": "Active",
        "statusColor": const Color(0xFF818CF8),
        "isHero": false,
      },
      {
        "id": "weather",
        "title": "Weather Live",
        "desc": "Dynamic weather forecast app with real-time geolocation & dynamic atmospheric UI.",
        "icon": Icons.cloud_queue_rounded,
        "url": AppUrls.weatherApp,
        "tech": ["Flutter", "OpenWeather", "Maps"],
        "status": "Deployed",
        "statusColor": const Color(0xFFF59E0B),
        "isHero": false,
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 100 : (isTablet ? 40 : (width < 380 ? 16 : 20)),
        vertical: isWeb ? 80 : 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(context, isDark, isWeb),
          SizedBox(height: isWeb ? 40 : 16),
          _buildBentoGrid(context, projects, isWeb, isTablet, isDark),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, bool isDark, bool isWeb) {
    final width = MediaQuery.of(context).size.width;
    final isCompact = width < 380;
    final badge = Container(
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 14 : (isCompact ? 8 : 10),
        vertical: isWeb ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: isCompact ? 5 : 6,
            height: isCompact ? 5 : 6,
            decoration: const BoxDecoration(
              color: Color(0xFF10B981),
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: isCompact ? 6 : 8),
          Text(
            isCompact ? "5 BUILDS" : "5 PRODUCTION BUILDS",
            style: GoogleFonts.spaceMono(
              fontSize: isWeb ? 10 : (isCompact ? 8.5 : 9.5),
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              letterSpacing: isCompact ? 0.6 : 1.0,
            ),
          ),
        ],
      ),
    );

    if (!isWeb) {
      return CreativeSectionHeader(
        number: "03",
        category: "Portfolio",
        title: "Featured Projects",
        isDark: isDark,
        trailing: badge,
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: CreativeSectionHeader(
            number: "03",
            category: "Portfolio",
            title: "Featured Projects",
            isDark: isDark,
          ),
        ),
        badge,
      ],
    );
  }

  Widget _buildBentoGrid(
    BuildContext context,
    List<Map<String, dynamic>> projects,
    bool isWeb,
    bool isTablet,
    bool isDark,
  ) {
    if (isWeb) {
      // Desktop Bento Grid Layout
      return Column(
        children: [
          // Row 1: Two Featured Cards sharing equal space (50% / 50%)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _BentoProjectCard(
                    project: projects[0],
                    isDark: isDark,
                    isHero: true,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _BentoProjectCard(
                    project: projects[1],
                    isDark: isDark,
                    isHero: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Row 2: 3 Cards across
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _BentoProjectCard(
                    project: projects[2],
                    isDark: isDark,
                    isHero: false,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _BentoProjectCard(
                    project: projects[3],
                    isDark: isDark,
                    isHero: false,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _BentoProjectCard(
                    project: projects[4],
                    isDark: isDark,
                    isHero: false,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    } else if (isTablet) {
      // Tablet 2-column Grid Layout
      return Column(
        children: [
          _BentoProjectCard(
            project: projects[0],
            isDark: isDark,
            isHero: true,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _BentoProjectCard(
                  project: projects[1],
                  isDark: isDark,
                  isHero: false,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _BentoProjectCard(
                  project: projects[2],
                  isDark: isDark,
                  isHero: false,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _BentoProjectCard(
                  project: projects[3],
                  isDark: isDark,
                  isHero: false,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _BentoProjectCard(
                  project: projects[4],
                  isDark: isDark,
                  isHero: false,
                ),
              ),
            ],
          ),
        ],
      );
    } else {
      // Mobile Single Column Stacked Layout
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: projects.length,
        separatorBuilder: (_, __) => const SizedBox(height: 20),
        itemBuilder: (context, index) {
          return _BentoProjectCard(
            project: projects[index],
            isDark: isDark,
            isHero: index == 0,
          );
        },
      );
    }
  }
}

class _BentoProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final bool isDark;
  final bool isHero;

  const _BentoProjectCard({
    required this.project,
    required this.isDark,
    required this.isHero,
  });

  @override
  State<_BentoProjectCard> createState() => _BentoProjectCardState();
}

class _BentoProjectCardState extends State<_BentoProjectCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final isDark = widget.isDark;
    final isHero = widget.isHero;
    final statusColor = p["statusColor"] as Color;

    return Consumer<CursorProvider>(
      builder: (context, cursorProvider, child) {
        return MouseRegion(
          onEnter: (_) {
            setState(() => isHovered = true);
            cursorProvider.setHovering(true);
          },
          onExit: (_) {
            setState(() => isHovered = false);
            cursorProvider.setHovering(false);
          },
          child: GestureDetector(
            onTap: () {
              cursorProvider.setHovering(false);
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => ProjectCaseStudy(
                  title: p["title"] as String,
                  url: p["url"] as String,
                  isDark: isDark,
                ),
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              transform: Matrix4.translationValues(0.0, isHovered ? -6.0 : 0.0, 0.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: isDark
                    ? (isHovered ? const Color(0xFF1E293B) : const Color(0xFF0F172A))
                    : (isHovered ? Colors.white : const Color(0xFFF8FAFC)),
                border: Border.all(
                  color: isHovered
                      ? AppColors.primary.withOpacity(0.7)
                      : (isDark
                          ? AppColors.primary.withOpacity(0.15)
                          : AppColors.primary.withOpacity(0.25)),
                  width: isHovered ? 1.5 : 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isHovered
                        ? AppColors.primary.withOpacity(0.18)
                        : Colors.black.withOpacity(isDark ? 0.2 : 0.04),
                    blurRadius: isHovered ? 28 : 12,
                    offset: Offset(0, isHovered ? 10 : 4),
                  ),
                ],
              ),
              padding: EdgeInsets.all(
                MediaQuery.of(context).size.width > 600
                    ? (isHero ? 28.0 : 22.0)
                    : (isHero ? 18.0 : 16.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Header Row: Status Badge & Category Pod Icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Status Badge with pulsing live dot
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: statusColor.withOpacity(0.3),
                            width: 0.8,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: statusColor,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: statusColor.withOpacity(0.6),
                                    blurRadius: 4,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              (p["status"] as String).toUpperCase(),
                              style: GoogleFonts.spaceMono(
                                color: statusColor,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Icon Pod
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.primary.withOpacity(0.15),
                            width: 0.8,
                          ),
                        ),
                        child: Center(
                          child: p["icon"] is FaIconData
                              ? FaIcon(
                                  p["icon"] as FaIconData,
                                  color: AppColors.primary,
                                  size: 16,
                                )
                              : Icon(
                                  p["icon"] as IconData?,
                                  color: AppColors.primary,
                                  size: 18,
                                ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Title & Description
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p["title"] as String,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.playfairDisplay(
                          color: isDark ? Colors.white : AppColors.lightText,
                          fontSize: isHero ? 26 : 21,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        height: isHero ? 48 : 38,
                        child: Text(
                          p["desc"] as String,
                          maxLines: isHero ? 3 : 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            color: isDark ? AppColors.darkTextDim : AppColors.lightTextDim,
                            fontSize: isHero ? 13.5 : 12.5,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Visualizer Sandbox Box
                  Container(
                    width: double.infinity,
                    height: isHero ? (MediaQuery.of(context).size.width > 600 ? 155.0 : 165.0) : 105.0,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.black.withOpacity(0.25)
                          : AppColors.primary.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark
                            ? AppColors.primary.withOpacity(0.12)
                            : AppColors.primary.withOpacity(0.18),
                        width: 0.8,
                      ),
                    ),
                    child: _buildProjectVisualizer(p["id"] as String, isDark, isHero),
                  ),

                  const SizedBox(height: 14),

                  // Footer: Tech Chips & Explore Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: (p["tech"] as List<String>)
                                .take(isHero ? 4 : 3)
                                .map((tech) => Padding(
                                      padding: const EdgeInsets.only(right: 6),
                                      child: _buildTechChip(tech, isDark),
                                    ))
                                .toList(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: isHovered
                              ? AppColors.primary
                              : AppColors.primary.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "EXPLORE",
                              style: GoogleFonts.spaceMono(
                                fontSize: 9.5,
                                fontWeight: FontWeight.bold,
                                color: isHovered ? Colors.white : AppColors.primary,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 12,
                              color: isHovered ? Colors.white : AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTechChip(String tech, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.07),
        border: Border.all(
          color: AppColors.primary.withOpacity(isDark ? 0.15 : 0.25),
          width: 0.6,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        tech,
        style: GoogleFonts.spaceMono(
          fontSize: 8.5,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildProjectVisualizer(String id, bool isDark, bool isHero) {
    switch (id) {
      case "expense":
        return _buildExpenseVisualizer(isDark, isHero);
      case "antigravity_remote":
        return _AntigravityBridgeVisualizer(
          isDark: isDark,
          isHero: isHero,
          isHovered: isHovered,
        );
      case "portfolio":
        return _buildPortfolioVisualizer(isDark);
      case "weather":
        return _buildWeatherVisualizer(isDark);
      case "muscle_metric":
        return _buildMuscleMetricVisualizer(isDark);
      default:
        return const SizedBox();
    }
  }

  Widget _buildExpenseVisualizer(bool isDark, bool isHero) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "TOTAL BALANCE",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.spaceMono(
                      fontSize: 8.5,
                      color: isDark ? Colors.white54 : Colors.black54,
                      letterSpacing: 1.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "\$12,845.50",
                      style: GoogleFonts.inter(
                        fontSize: isHero ? 19 : 15,
                        fontWeight: FontWeight.w900,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF10B981).withOpacity(0.3),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.trending_up_rounded,
                    size: 12,
                    color: Color(0xFF10B981),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "+14.2%",
                    style: GoogleFonts.spaceMono(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF10B981),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (isHero) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              _buildMiniStatBadge("INCOME", "\$8,420", const Color(0xFF10B981), isDark),
              _buildMiniStatBadge("SPENT", "\$3,210", const Color(0xFFF43F5E), isDark),
              _buildMiniStatBadge("SAVINGS", "62%", AppColors.primary, isDark),
            ],
          ),
        ],
        SizedBox(height: isHero ? 6 : 4),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: CustomPaint(
              painter: _SparklineAreaPainter(
                color: AppColors.primary,
                points: [0.15, 0.3, 0.25, 0.55, 0.4, 0.75, 0.65, 0.95],
                isDark: isDark,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMiniStatBadge(String label, String value, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.spaceMono(
              fontSize: 7.0,
              color: isDark ? Colors.white54 : Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 9.5,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioVisualizer(bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Top browser bar
        Row(
          children: [
            Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFEF4444))),
            const SizedBox(width: 4),
            Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFF59E0B))),
            const SizedBox(width: 4),
            Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF10B981))),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                height: 12,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white12 : Colors.black.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    Icon(Icons.lock_rounded, size: 7, color: isDark ? Colors.white54 : Colors.black45),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        "portfolio.dev",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.spaceMono(fontSize: 6.5, color: isDark ? Colors.white60 : Colors.black54),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Mock Content layout
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 24, height: 4, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 4),
                Container(width: 18, height: 3, decoration: BoxDecoration(color: isDark ? Colors.white30 : Colors.black26, borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 3),
                Container(width: 20, height: 3, decoration: BoxDecoration(color: isDark ? Colors.white30 : Colors.black26, borderRadius: BorderRadius.circular(2))),
              ],
            ),
            const Spacer(),
            Row(
              children: List.generate(
                3,
                (index) => Container(
                  margin: const EdgeInsets.only(left: 4),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    border: Border.all(color: AppColors.primary.withOpacity(0.2), width: 0.8),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary.withOpacity(0.5),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeatherVisualizer(bool isDark) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 160),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF59E0B).withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.wb_sunny_rounded,
                        color: Color(0xFFF59E0B),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "24°C",
                          style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w900),
                        ),
                        Text(
                          "Sunny • SF",
                          style: GoogleFonts.spaceMono(fontSize: 7.5, color: isDark ? Colors.white60 : Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildWeatherForecastPill("MON", "☀️ 26°", const Color(0xFFF59E0B)),
                    const SizedBox(height: 2),
                    _buildWeatherForecastPill("TUE", "🌦️ 22°", const Color(0xFF3B82F6)),
                    const SizedBox(height: 2),
                    _buildWeatherForecastPill("WED", "🌧️ 18°", const Color(0xFF6366F1)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWeatherForecastPill(String day, String forecast, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            day,
            style: GoogleFonts.spaceMono(fontSize: 7.5, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(width: 4),
          Text(
            forecast,
            style: GoogleFonts.inter(fontSize: 7.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildMuscleMetricVisualizer(bool isDark) {
    const accentColor = Color(0xFFF43F5E);
    return Row(
      children: [
        SizedBox(
          width: 38,
          height: 38,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: 0.82,
                strokeWidth: 3.0,
                backgroundColor: accentColor.withOpacity(0.15),
                valueColor: const AlwaysStoppedAnimation<Color>(accentColor),
              ),
              FaIcon(
                FontAwesomeIcons.dumbbell,
                size: 13,
                color: accentColor,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 5,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "BENCH PRESS PR",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.spaceMono(
                  fontSize: 8,
                  color: isDark ? Colors.white60 : Colors.black54,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "105 KG • +12.5%",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 4,
          child: SizedBox(
            height: 30,
            child: CustomPaint(
              painter: _SparklineAreaPainter(
                color: accentColor,
                points: [0.25, 0.4, 0.35, 0.6, 0.5, 0.8, 1.0],
                isDark: isDark,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SparklineAreaPainter extends CustomPainter {
  final Color color;
  final List<double> points;
  final bool isDark;

  _SparklineAreaPainter({
    required this.color,
    required this.points,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final double dx = size.width / (points.length - 1);
    final path = Path();
    final fillPath = Path();

    path.moveTo(0, size.height * (1.0 - points[0]));
    fillPath.moveTo(0, size.height);
    fillPath.lineTo(0, size.height * (1.0 - points[0]));

    for (int i = 1; i < points.length; i++) {
      final x = i * dx;
      final y = size.height * (1.0 - points[i]);
      path.lineTo(x, y);
      fillPath.lineTo(x, y);
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withOpacity(0.25),
          color.withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AntigravityBridgeVisualizer extends StatefulWidget {
  final bool isDark;
  final bool isHero;
  final bool isHovered;

  const _AntigravityBridgeVisualizer({
    required this.isDark,
    required this.isHero,
    required this.isHovered,
  });

  @override
  State<_AntigravityBridgeVisualizer> createState() =>
      _AntigravityBridgeVisualizerState();
}

class _AntigravityBridgeVisualizerState
    extends State<_AntigravityBridgeVisualizer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFF38BDF8);
    const emeraldColor = Color(0xFF10B981);
    final isDark = widget.isDark;

    if (!widget.isHero) {
      return _buildCompactBridge(isDark, accentColor, emeraldColor);
    }

    final panelFill = isDark
        ? const Color(0xFF0B1221).withOpacity(0.92)
        : Colors.white.withOpacity(0.9);
    final panelBorder = isDark
        ? accentColor.withOpacity(widget.isHovered ? 0.42 : 0.22)
        : AppColors.primary.withOpacity(widget.isHovered ? 0.38 : 0.2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Telemetry Bar
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      final pulse =
                          0.55 + 0.45 * ((_controller.value * 2 - 1).abs());
                      return Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: emeraldColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: emeraldColor.withOpacity(0.65 * pulse),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "BRIDGE :8787",
                    style: GoogleFonts.spaceMono(
                      fontSize: 8.5,
                      fontWeight: FontWeight.bold,
                      color: isDark ? accentColor : AppColors.primary,
                      letterSpacing: 0.7,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      "• Wi-Fi LAN • USB ADB",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.lightText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: emeraldColor.withOpacity(0.14),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: emeraldColor.withOpacity(0.32),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.wifi_tethering_rounded,
                    size: 11,
                    color: emeraldColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "WS LIVE",
                    style: GoogleFonts.spaceMono(
                      fontSize: 8.5,
                      fontWeight: FontWeight.bold,
                      color: emeraldColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Dual-Stack Cockpit <-> Workstation Stage
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left Node: Mobile Cockpit
              Expanded(
                flex: 4,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: panelFill,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: panelBorder, width: 0.9),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Mini phone header
                      Row(
                        children: [
                          Icon(
                            Icons.smartphone_rounded,
                            size: 10,
                            color: isDark ? accentColor : AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              "COCKPIT",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.spaceMono(
                                fontSize: 7.0,
                                fontWeight: FontWeight.bold,
                                color:
                                    isDark ? accentColor : AppColors.primary,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ),
                          Container(
                            width: 10,
                            height: 3,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white24 : Colors.black12,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),

                      // Mini live agent timeline rows
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTimelineMiniRow(
                            dotColor: emeraldColor,
                            label: "transcript.jsonl",
                            barFraction: 0.85,
                            isDark: isDark,
                          ),
                          const SizedBox(height: 4),
                          _buildTimelineMiniRow(
                            dotColor: accentColor,
                            label: "Prompt queued",
                            barFraction: 0.62,
                            isDark: isDark,
                          ),
                        ],
                      ),

                      // Mini prompt dispatch bar
                      Container(
                        height: 17,
                        padding: const EdgeInsets.only(left: 6, right: 3),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.05)
                              : AppColors.primary.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.08)
                                : AppColors.primary.withOpacity(0.14),
                            width: 0.7,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              ">_",
                              style: GoogleFonts.spaceMono(
                                fontSize: 7.0,
                                fontWeight: FontWeight.bold,
                                color:
                                    isDark ? accentColor : AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                "Dispatch...",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 7.0,
                                  color:
                                      isDark ? Colors.white54 : Colors.black45,
                                ),
                              ),
                            ),
                            Container(
                              width: 11,
                              height: 11,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_upward_rounded,
                                size: 7.5,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Center Node: Animated Bi-Directional Bridge
              SizedBox(
                width: 56,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          return CustomPaint(
                            painter: _BridgeLinkPainter(
                              progress: _controller.value,
                              cyanColor: accentColor,
                              blueColor: AppColors.primary,
                              emeraldColor: emeraldColor,
                              isDark: isDark,
                              isHovered: widget.isHovered,
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2.5,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF0A101E)
                            : const Color(0xFFF1F6FD),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: accentColor.withOpacity(0.35),
                          width: 0.7,
                        ),
                      ),
                      child: Text(
                        "UDP :8788",
                        style: GoogleFonts.spaceMono(
                          fontSize: 6.5,
                          fontWeight: FontWeight.bold,
                          color: isDark ? accentColor : AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Right Node: Host Workstation & Screen Stream
              Expanded(
                flex: 5,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: panelFill,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: panelBorder, width: 0.9),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Mini host titlebar
                      Row(
                        children: [
                          Container(
                            width: 4.5,
                            height: 4.5,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFEF4444),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Container(
                            width: 4.5,
                            height: 4.5,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFF59E0B),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Container(
                            width: 4.5,
                            height: 4.5,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: emeraldColor,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              "HOST",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.spaceMono(
                                fontSize: 6.8,
                                fontWeight: FontWeight.bold,
                                color:
                                    isDark ? Colors.white54 : Colors.black54,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4.5,
                              vertical: 1.5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.16),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              "HD 8 FPS",
                              style: GoogleFonts.spaceMono(
                                fontSize: 6.5,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? const Color(0xFF60A5FA)
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),

                      // Mini live screen capture frame
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.black.withOpacity(0.45)
                                : AppColors.primary.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: accentColor.withOpacity(0.18),
                              width: 0.6,
                            ),
                          ),
                          child: Row(
                            children: [
                              // Mini IDE sidebar column
                              Container(
                                width: 10,
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.05)
                                      : AppColors.primary.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(2.5),
                                ),
                                padding: const EdgeInsets.all(2),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      height: 2,
                                      color: accentColor.withOpacity(0.7),
                                    ),
                                    Container(
                                      height: 2,
                                      color: isDark
                                          ? Colors.white24
                                          : Colors.black26,
                                    ),
                                    Container(
                                      height: 2,
                                      color: isDark
                                          ? Colors.white24
                                          : Colors.black26,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 6),
                              // Mini streamed code / terminal preview
                              Expanded(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildCodeLine(0.78, accentColor, isDark),
                                    _buildCodeLine(0.55, emeraldColor, isDark),
                                    _buildCodeLine(
                                        0.9, AppColors.primary, isDark),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),

                      // Bottom security & RPC strip
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.lock_outline_rounded,
                                  size: 8.5,
                                  color: emeraldColor,
                                ),
                                const SizedBox(width: 3),
                                Flexible(
                                  child: Text(
                                    "PIN + SHA256",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.spaceMono(
                                      fontSize: 6.8,
                                      fontWeight: FontWeight.bold,
                                      color: emeraldColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "RPC",
                            style: GoogleFonts.spaceMono(
                              fontSize: 6.8,
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? accentColor.withOpacity(0.85)
                                  : AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineMiniRow({
    required Color dotColor,
    required String label,
    required double barFraction,
    required bool isDark,
  }) {
    return Row(
      children: [
        Container(
          width: 4.5,
          height: 4.5,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.spaceMono(
                  fontSize: 6.3,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white70 : AppColors.lightTextDim,
                ),
              ),
              const SizedBox(height: 1.5),
              FractionallySizedBox(
                widthFactor: barFraction,
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    color: dotColor.withOpacity(0.45),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCodeLine(double widthFactor, Color color, bool isDark) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: 3,
        decoration: BoxDecoration(
          color: color.withOpacity(isDark ? 0.55 : 0.65),
          borderRadius: BorderRadius.circular(1.5),
        ),
      ),
    );
  }

  Widget _buildCompactBridge(
      bool isDark, Color accentColor, Color emeraldColor) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: accentColor.withOpacity(0.1),
            border: Border.all(
              color: accentColor.withOpacity(0.28),
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.phonelink_rounded,
              size: 21,
              color: Color(0xFF38BDF8),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "BRIDGE :8787",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.spaceMono(
                        fontSize: 8.5,
                        fontWeight: FontWeight.bold,
                        color: isDark ? accentColor : AppColors.primary,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: emeraldColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "WS LIVE",
                      style: GoogleFonts.spaceMono(
                        fontSize: 7.0,
                        fontWeight: FontWeight.bold,
                        color: emeraldColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "Wi-Fi LAN • USB ADB",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  _buildChip("UDP :8788", accentColor),
                  const SizedBox(width: 5),
                  _buildChip("HD 8 FPS", AppColors.primary),
                  const SizedBox(width: 5),
                  _buildChip("SHA256", emeraldColor),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChip(String label, Color color) {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5.5, vertical: 2),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: color.withOpacity(0.22),
            width: 0.6,
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.spaceMono(
            fontSize: 6.8,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _BridgeLinkPainter extends CustomPainter {
  final double progress;
  final Color cyanColor;
  final Color blueColor;
  final Color emeraldColor;
  final bool isDark;
  final bool isHovered;

  _BridgeLinkPainter({
    required this.progress,
    required this.cyanColor,
    required this.blueColor,
    required this.emeraldColor,
    required this.isDark,
    required this.isHovered,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final topY = size.height * 0.28;
    final bottomY = size.height * 0.72;

    final trackPaintTop = Paint()
      ..color = blueColor.withOpacity(isDark ? 0.28 : 0.24)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final trackPaintBottom = Paint()
      ..color = cyanColor.withOpacity(isDark ? 0.3 : 0.26)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    _drawDashedLine(canvas, Offset(2, topY), Offset(size.width - 2, topY),
        trackPaintTop);
    _drawDashedLine(canvas, Offset(2, bottomY),
        Offset(size.width - 2, bottomY), trackPaintBottom);

    // Packet moving left -> right (Phone prompt -> Host)
    final tx = 4 + (size.width - 8) * progress;
    _drawPacket(canvas, Offset(tx, topY), cyanColor);

    // Packet moving right -> left (Host frame/timeline -> Phone)
    final rx = (size.width - 4) - (size.width - 8) * ((progress + 0.5) % 1.0);
    _drawPacket(canvas, Offset(rx, bottomY), emeraldColor);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const dashWidth = 3.5;
    const dashSpace = 3.0;
    double x = start.dx;
    while (x < end.dx) {
      final nextX = (x + dashWidth).clamp(start.dx, end.dx);
      canvas.drawLine(Offset(x, start.dy), Offset(nextX, start.dy), paint);
      x += dashWidth + dashSpace;
    }
  }

  void _drawPacket(Canvas canvas, Offset center, Color color) {
    final glowPaint = Paint()
      ..color = color.withOpacity(isHovered ? 0.55 : 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    final corePaint = Paint()..color = color;

    canvas.drawCircle(center, isHovered ? 4.5 : 3.8, glowPaint);
    canvas.drawCircle(center, 2.2, corePaint);
  }

  @override
  bool shouldRepaint(covariant _BridgeLinkPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isHovered != isHovered ||
        oldDelegate.isDark != isDark;
  }
}
