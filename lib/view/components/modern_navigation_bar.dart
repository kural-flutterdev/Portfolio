import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/utils/app_colors.dart';
import 'package:portfolio/utils/theme_provider.dart';
import 'package:portfolio/utils/cursor_provider.dart';
import 'package:provider/provider.dart';

class ModernNavigationBar extends StatelessWidget {
  final Function(GlobalKey) scrollToSection;
  final GlobalKey aboutKey;
  final GlobalKey experienceKey;
  final GlobalKey skillsKey;
  final GlobalKey projectsKey;
  final GlobalKey educationKey;
  final GlobalKey certificationsKey;

  const ModernNavigationBar({
    super.key,
    required this.scrollToSection,
    required this.aboutKey,
    required this.experienceKey,
    required this.skillsKey,
    required this.projectsKey,
    required this.educationKey,
    required this.certificationsKey,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWeb = width > 900;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final edge = isDark ? Colors.white.withOpacity(.08) : AppColors.primary.withOpacity(.14);
    final fill = isDark ? AppColors.darkSurface.withOpacity(.94) : AppColors.lightSurface.withOpacity(.96);
    final horizontalMargin = width > 1300 ? 72.0 : (isWeb ? 36.0 : 18.0);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalMargin, vertical: 20),
      height: 62,
      padding: EdgeInsets.symmetric(horizontal: isWeb ? 20 : 14),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: edge),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(isDark ? .17 : .045), blurRadius: 22, offset: const Offset(0, 8))],
      ),
      child: Row(
        children: [
          _logo(isDark, isWeb ? 15 : 13),
          if (isWeb) ...[
            const Spacer(),
            _link('About', aboutKey, isDark),
            _link('Experience', experienceKey, isDark),
            _link('Projects', projectsKey, isDark),
            _link('Skills', skillsKey, isDark),
            const SizedBox(width: 12),
            Container(width: 1, height: 24, color: edge),
            const SizedBox(width: 16),
            _themeToggle(themeProvider, isDark),
          ] else ...[
            const Spacer(),
            _themeToggle(themeProvider, isDark),
            const SizedBox(width: 10),
            Consumer<CursorProvider>(builder: (context, cursor, child) => MouseRegion(
              onEnter: (_) => cursor.setHovering(true),
              onExit: (_) => cursor.setHovering(false),
              child: IconButton(
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(6),
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: Icon(Icons.menu_rounded, color: isDark ? AppColors.darkText : AppColors.lightText, size: 21),
              ),
            )),
          ],
        ],
      ),
    );
  }

  Widget _logo(bool isDark, double fontSize) => RichText(text: TextSpan(children: [
    TextSpan(text: 'KURALARASU', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: fontSize, color: isDark ? Colors.white : Colors.black87)),
    TextSpan(text: '.', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w900, fontSize: fontSize, color: AppColors.primary)),
  ]));

  Widget _glass(bool isDark, Color strokeColor, Color backgroundFill, EdgeInsetsGeometry padding, Widget child) => Container(
    decoration: BoxDecoration(color: backgroundFill, borderRadius: BorderRadius.circular(30), border: Border.all(color: strokeColor), boxShadow: [BoxShadow(color: Colors.black.withOpacity(isDark ? 0.15 : 0.03), blurRadius: 15, offset: const Offset(0, 8))]),
    child: ClipRRect(borderRadius: BorderRadius.circular(30), child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20), child: Padding(padding: padding, child: child))),
  );

  Widget _link(String title, GlobalKey key, bool isDark) => _InteractiveNavLink(
    title: title,
    onTap: () => scrollToSection(key),
    isDark: isDark,
  );

  Widget _themeToggle(ThemeProvider provider, bool isDark) => Consumer<CursorProvider>(builder: (context, cursor, child) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => cursor.setHovering(true),
    onExit: (_) => cursor.setHovering(false),
    child: GestureDetector(
      onTap: provider.toggleTheme,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 54,
        height: 26,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), color: isDark ? const Color(0xFF1E293B) : const Color(0xFFDCE6F2), border: Border.all(color: isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.06))),
        child: Stack(children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOutCubic,
            alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(width: 18, height: 18, margin: const EdgeInsets.symmetric(horizontal: 3), decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary, boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 4, offset: const Offset(0, 1))])),
          ),
          Align(alignment: Alignment.centerLeft, child: Padding(padding: const EdgeInsets.only(left: 6), child: Icon(Icons.light_mode_rounded, size: 11, color: isDark ? Colors.white38 : Colors.white))),
          Align(alignment: Alignment.centerRight, child: Padding(padding: const EdgeInsets.only(right: 6), child: Icon(Icons.dark_mode_rounded, size: 11, color: isDark ? Colors.white : Colors.black38))),
        ]),
      ),
    ),
  ));
}

class _InteractiveNavLink extends StatefulWidget {
  final String title;
  final VoidCallback onTap;
  final bool isDark;
  const _InteractiveNavLink({required this.title, required this.onTap, required this.isDark});
  @override
  State<_InteractiveNavLink> createState() => _InteractiveNavLinkState();
}

class _InteractiveNavLinkState extends State<_InteractiveNavLink> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    final cursor = Provider.of<CursorProvider>(context, listen: false);
    return MouseRegion(
      onEnter: (_) { setState(() => isHovered = true); cursor.setHovering(true); },
      onExit: (_) { setState(() => isHovered = false); cursor.setHovering(false); },
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(30),
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), color: isHovered ? (widget.isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.03)) : Colors.transparent),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            AnimatedDefaultTextStyle(duration: const Duration(milliseconds: 200), style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: isHovered ? (widget.isDark ? Colors.white : Colors.black) : (widget.isDark ? Colors.white60 : Colors.black54), letterSpacing: 2), child: Text(widget.title.toUpperCase())),
            AnimatedContainer(duration: const Duration(milliseconds: 250), curve: Curves.easeOutCubic, width: isHovered ? 6 : 0, height: 6, margin: EdgeInsets.only(left: isHovered ? 6 : 0), decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.6), blurRadius: 4)])),
          ]),
        ),
      ),
    );
  }
}
