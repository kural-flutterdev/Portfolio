// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/utils/app_colors.dart';
import 'package:portfolio/utils/app_urls.dart';
import 'package:url_launcher/url_launcher.dart';

class HeaderSection extends StatelessWidget {
  final Function(GlobalKey) scrollToSection;
  final VoidCallback onGetInTouch;

  const HeaderSection({
    super.key,
    required this.scrollToSection,
    required this.onGetInTouch,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final horizontal = width > 1300 ? 112.0 : (isWide ? 72.0 : (width < 380 ? 16.0 : 20.0));

    return Padding(
      padding: EdgeInsets.fromLTRB(horizontal, isWide ? 78 : 28, horizontal, isWide ? 72 : 28),
      child: Column(
        children: [
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 6, child: _intro(context, isDark, isWide)),
                const SizedBox(width: 48),
                Expanded(flex: 4, child: _portrait(context, isDark, true)),
              ],
            )
          else ...[
            _portrait(context, isDark, false),
            const SizedBox(height: 20),
            _intro(context, isDark, false),
          ],
          SizedBox(height: isWide ? 48 : 24),
          _quickFacts(context, isDark, isWide),
        ],
      ),
    );
  }

  Widget _intro(BuildContext context, bool isDark, bool isWide) {
    final ink = isDark ? AppColors.darkText : AppColors.lightText;
    final muted = isDark ? AppColors.darkTextDim : AppColors.lightTextDim;
    final align = isWide ? CrossAxisAlignment.start : CrossAxisAlignment.center;
    final textAlign = isWide ? TextAlign.left : TextAlign.center;

    return Column(
      crossAxisAlignment: align,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(isDark ? .12 : .08),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.primary.withOpacity(.24)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'OPEN TO NEW OPPORTUNITIES',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    color: AppColors.primary,
                    fontSize: MediaQuery.of(context).size.width < 380 ? 9.0 : 10.0,
                    fontWeight: FontWeight.w800,
                    letterSpacing: MediaQuery.of(context).size.width < 380 ? 0.6 : 0.9,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: isWide ? 26 : 14),
        Text('Hello, I’m Kuralarasu.', textAlign: textAlign,
          style: GoogleFonts.inter(color: muted, fontSize: isWide ? 18 : 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Text(
          'I build products\nfor the real world.',
          textAlign: textAlign,
          style: GoogleFonts.playfairDisplay(
            color: ink,
            fontSize: isWide ? 60 : (MediaQuery.of(context).size.width < 380 ? 34 : 40),
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -1.0,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.flutter_dash_rounded, color: AppColors.primary, size: 23),
            const SizedBox(width: 10),
            Flexible(
              child: Text('Full-Stack Flutter Developer', textAlign: textAlign,
                style: GoogleFonts.inter(color: ink, fontSize: isWide ? 18 : 16, fontWeight: FontWeight.w700)),
            ),
          ],
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'I turn complex ideas into polished, high-performance mobile and web applications — from the first sketch to the final release.',
            textAlign: textAlign,
            style: GoogleFonts.inter(color: muted, fontSize: 15, height: 1.75, fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isWide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            _actionButton(
              label: 'View Resume',
              icon: Icons.arrow_outward_rounded,
              filled: true,
              isDark: isDark,
              onPressed: () => _launchURL(AppUrls.resume),
            ),
            _actionButton(
              label: 'Let’s talk',
              icon: Icons.mail_outline_rounded,
              filled: false,
              isDark: isDark,
              onPressed: onGetInTouch,
            ),
          ],
        ),
      ],
    );
  }

  Widget _actionButton({required String label, required IconData icon, required bool filled, required bool isDark, required VoidCallback onPressed}) {
    final foreground = filled ? Colors.white : (isDark ? AppColors.darkText : AppColors.lightText);
    return Material(
      color: filled ? AppColors.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: filled ? AppColors.primary : AppColors.primary.withOpacity(.32)),
            boxShadow: filled ? [BoxShadow(color: AppColors.primary.withOpacity(.2), blurRadius: 18, offset: const Offset(0, 8))] : null,
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(label, style: GoogleFonts.inter(color: foreground, fontSize: 13, fontWeight: FontWeight.w800)),
            const SizedBox(width: 10),
            Icon(icon, size: 16, color: foreground),
          ]),
        ),
      ),
    );
  }

  Widget _portrait(BuildContext context, bool isDark, bool isWide) {
    final width = MediaQuery.of(context).size.width;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final targetWidth = isWide ? 390.0 : (width - (width < 380 ? 32.0 : 40.0) - 20.0).clamp(200.0, 280.0);
    final targetHeight = targetWidth * (isWide ? (440.0 / 390.0) : (320.0 / 280.0));

    return Center(
      child: SizedBox(
        width: targetWidth,
        height: targetHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              top: 18,
              left: 18,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(.12),
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
            Positioned.fill(
              right: 18,
              bottom: 18,
              child: Container(
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.primary.withOpacity(.2)),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(isDark ? .2 : .07), blurRadius: 36, offset: const Offset(0, 18))],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(27),
                  child: Image.asset(
                    'assets/images/flutter_developer.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: surface,
                      child: Icon(Icons.person_rounded, size: 100, color: AppColors.primary.withOpacity(.65)),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickFacts(BuildContext context, bool isDark, bool isWide) {
    final width = MediaQuery.of(context).size.width;
    final border = isDark ? Colors.white.withOpacity(.08) : AppColors.primary.withOpacity(.12);
    final muted = isDark ? AppColors.darkTextDim : AppColors.lightTextDim;
    final facts = [
      ('01', 'Thoughtful design'),
      ('02', 'Reliable engineering'),
      ('03', 'Cross-platform craft'),
    ];
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isWide ? 28 : 14, vertical: 16),
      decoration: BoxDecoration(
        color: (isDark ? AppColors.darkSurface : AppColors.lightSurface).withOpacity(.7),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: Wrap(
        alignment: isWide ? WrapAlignment.spaceBetween : WrapAlignment.center,
        runSpacing: 14,
        spacing: isWide ? 28 : 16,
        children: facts.map((fact) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(fact.$1, style: GoogleFonts.spaceMono(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w700)),
            const SizedBox(width: 8),
            Text(fact.$2, style: GoogleFonts.inter(color: muted, fontSize: width < 380 ? 11 : 12, fontWeight: FontWeight.w700)),
          ],
        )).toList(),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }
}
