import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants/app_constants.dart';
import '../localization/app_localizations.dart';
import '../localization/language_cubit.dart';
import '../responsive/breakpoints.dart';
import '../theme/theme_cubit.dart';
import 'app_icon.dart';

class AppNavbar extends StatelessWidget implements PreferredSizeWidget {
  final Function(String sectionId) onNavTap;
  final String activeSection;

  const AppNavbar({
    super.key,
    required this.onNavTap,
    required this.activeSection,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: preferredSize.height,
          decoration: BoxDecoration(
            color: (isDark ? const Color(0xFF090D16) : const Color(0xFFFFFFFF))
                .withOpacity(0.85),
            border: Border(
              bottom: BorderSide(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                width: 1,
              ),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.isDesktop ? 32 : 16,
                ),
                child: Row(
                  children: [
                    // Brand / Logo
                    GestureDetector(
                      onTap: () => onNavTap(AppConstants.heroSectionId),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF00F2FE), Color(0xFF4FACFE)],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const AppIcon(
                                FontAwesomeIcons.code,
                                size: 16,
                                color: Color(0xFF090D16),
                              ),
                            ),
                            const SizedBox(width: 10),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: isArabic ? 'أحمد الشحات' : 'Ahmed Mohamed',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: isDark ? Colors.white : const Color(0xFF0F172A),
                                    ),
                                  ),
                                  TextSpan(
                                    text: '.',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: accent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),

                    // Desktop Nav Items
                    if (context.isDesktop) ...[
                      _NavButton(
                        label: loc.get('nav_about'),
                        isActive: activeSection == AppConstants.aboutSectionId,
                        onTap: () => onNavTap(AppConstants.aboutSectionId),
                      ),
                      _NavButton(
                        label: loc.get('nav_experience'),
                        isActive: activeSection == AppConstants.experienceSectionId,
                        onTap: () => onNavTap(AppConstants.experienceSectionId),
                      ),
                      _NavButton(
                        label: loc.get('nav_projects'),
                        isActive: activeSection == AppConstants.projectsSectionId,
                        onTap: () => onNavTap(AppConstants.projectsSectionId),
                      ),
                      _NavButton(
                        label: loc.get('nav_skills'),
                        isActive: activeSection == AppConstants.skillsSectionId,
                        onTap: () => onNavTap(AppConstants.skillsSectionId),
                      ),
                      _NavButton(
                        label: loc.get('nav_engineering'),
                        isActive: activeSection == AppConstants.engineeringSectionId,
                        onTap: () => onNavTap(AppConstants.engineeringSectionId),
                      ),
                      _NavButton(
                        label: loc.get('nav_education'),
                        isActive: activeSection == AppConstants.educationSectionId,
                        onTap: () => onNavTap(AppConstants.educationSectionId),
                      ),
                      const SizedBox(width: 16),
                    ],

                    // Theme Switch
                    IconButton(
                      tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                      icon: AppIcon(
                        isDark ? FontAwesomeIcons.sun : FontAwesomeIcons.moon,
                        size: 16,
                        color: isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A),
                      ),
                      onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                    ),

                    // Language Switch
                    TextButton(
                      onPressed: () => context.read<LanguageCubit>().toggleLanguage(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: accent.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: accent.withOpacity(0.4)),
                        ),
                        child: Text(
                          isArabic ? 'EN' : 'عربي',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: accent,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    // CTA Button (Desktop)
                    if (context.isDesktop)
                      ElevatedButton(
                        onPressed: () => onNavTap(AppConstants.contactSectionId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: const Color(0xFF090D16),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          loc.get('nav_talk'),
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                        ),
                      ),

                    // Mobile Drawer Hamburger
                    if (!context.isDesktop)
                      IconButton(
                        icon: const Icon(Icons.menu_rounded, size: 28),
                        onPressed: () {
                          final scaffold = Scaffold.of(context);
                          if (scaffold.hasDrawer) {
                            scaffold.openDrawer();
                          } else if (scaffold.hasEndDrawer) {
                            scaffold.openEndDrawer();
                          }
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w500,
                  color: widget.isActive
                      ? accent
                      : (_isHovered
                          ? (isDark ? Colors.white : Colors.black)
                          : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B))),
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: widget.isActive || _isHovered ? 16 : 0,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
