import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants/app_constants.dart';
import '../localization/app_localizations.dart';
import '../localization/language_cubit.dart';
import '../theme/theme_cubit.dart';
import 'app_icon.dart';

class AppDrawer extends StatelessWidget {
  final Function(String sectionId) onNavTap;
  final String activeSection;

  const AppDrawer({
    super.key,
    required this.onNavTap,
    required this.activeSection,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return Drawer(
      backgroundColor: isDark ? const Color(0xFF090D16) : const Color(0xFFFFFFFF),
      child: SafeArea(
        child: Column(
          children: [
            // Drawer Header
            Padding(
              padding: const EdgeInsets.all(24.0),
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
                      size: 18,
                      color: Color(0xFF090D16),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isArabic ? 'أحمد محمد الشحات' : 'Ahmed Mohamed',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : const Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          'Flutter Developer',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(),

            // Nav List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                children: [
                  _DrawerItem(
                    label: loc.get('nav_home'),
                    icon: FontAwesomeIcons.house,
                    isActive: activeSection == AppConstants.heroSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.heroSectionId);
                    },
                  ),
                  _DrawerItem(
                    label: loc.get('nav_about'),
                    icon: FontAwesomeIcons.user,
                    isActive: activeSection == AppConstants.aboutSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.aboutSectionId);
                    },
                  ),
                  _DrawerItem(
                    label: loc.get('nav_experience'),
                    icon: FontAwesomeIcons.briefcase,
                    isActive: activeSection == AppConstants.experienceSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.experienceSectionId);
                    },
                  ),
                  _DrawerItem(
                    label: loc.get('nav_projects'),
                    icon: FontAwesomeIcons.layerGroup,
                    isActive: activeSection == AppConstants.projectsSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.projectsSectionId);
                    },
                  ),
                  _DrawerItem(
                    label: loc.get('nav_skills'),
                    icon: FontAwesomeIcons.laptopCode,
                    isActive: activeSection == AppConstants.skillsSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.skillsSectionId);
                    },
                  ),
                  _DrawerItem(
                    label: loc.get('nav_engineering'),
                    icon: FontAwesomeIcons.gears,
                    isActive: activeSection == AppConstants.engineeringSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.engineeringSectionId);
                    },
                  ),
                  _DrawerItem(
                    label: loc.get('nav_education'),
                    icon: FontAwesomeIcons.graduationCap,
                    isActive: activeSection == AppConstants.educationSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.educationSectionId);
                    },
                  ),
                  _DrawerItem(
                    label: loc.get('nav_contact'),
                    icon: FontAwesomeIcons.envelope,
                    isActive: activeSection == AppConstants.contactSectionId,
                    onTap: () {
                      Navigator.pop(context);
                      onNavTap(AppConstants.contactSectionId);
                    },
                  ),
                ],
              ),
            ),

            // Controls Footer
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                          icon: AppIcon(
                            isDark ? FontAwesomeIcons.sun : FontAwesomeIcons.moon,
                            size: 14,
                          ),
                          label: Text(isDark ? 'Light Mode' : 'Dark Mode'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () => context.read<LanguageCubit>().toggleLanguage(),
                        child: Text(isArabic ? 'English' : 'عربي'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        onNavTap(AppConstants.contactSectionId);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: const Color(0xFF090D16),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        loc.get('nav_talk'),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String label;
  final dynamic icon;
  final bool isActive;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return ListTile(
      leading: AppIcon(
        icon,
        size: 18,
        color: isActive ? accent : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          color: isActive
              ? accent
              : (isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A)),
        ),
      ),
      selected: isActive,
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
