import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_constants.dart';
import '../localization/app_localizations.dart';
import '../localization/language_cubit.dart';
import '../responsive/breakpoints.dart';
import '../theme/theme_cubit.dart';
import 'app_icon.dart';

class Footer extends StatelessWidget {
  final Function(String sectionId)? onNavTap;

  const Footer({
    super.key,
    this.onNavTap,
  });

  Future<void> _launchUrl(String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF090D16) : const Color(0xFFF1F5F9),
        border: Border(
          top: BorderSide(
            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
            width: 1,
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand Info
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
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
                              Text(
                                isArabic ? 'أحمد محمد الشحات' : 'Ahmed Mohamed El Shahat',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            loc.get('hero_subtitle'),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (context.isDesktop) const SizedBox(width: 48),

                    // Quick Links (Desktop/Tablet)
                    if (!context.isMobile)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Navigation',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: accent,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _FooterLink(
                              label: loc.get('nav_about'),
                              onTap: () => onNavTap?.call(AppConstants.aboutSectionId),
                            ),
                            _FooterLink(
                              label: loc.get('nav_experience'),
                              onTap: () => onNavTap?.call(AppConstants.experienceSectionId),
                            ),
                            _FooterLink(
                              label: loc.get('nav_projects'),
                              onTap: () => onNavTap?.call(AppConstants.projectsSectionId),
                            ),
                            _FooterLink(
                              label: loc.get('nav_skills'),
                              onTap: () => onNavTap?.call(AppConstants.skillsSectionId),
                            ),
                          ],
                        ),
                      ),

                    // Social & Connect
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Connect',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: accent,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _SocialIconButton(
                                icon: FontAwesomeIcons.github,
                                tooltip: 'GitHub',
                                onTap: () => _launchUrl(AppConstants.githubUrl),
                              ),
                              const SizedBox(width: 10),
                              _SocialIconButton(
                                icon: FontAwesomeIcons.envelope,
                                tooltip: 'Email',
                                onTap: () => _launchUrl('mailto:${AppConstants.email}'),
                              ),
                              const SizedBox(width: 10),
                              _SocialIconButton(
                                icon: FontAwesomeIcons.filePdf,
                                tooltip: 'CV / Resume',
                                onTap: () => _launchUrl(AppConstants.flowCvUrl),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            AppConstants.location,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
                const Divider(),
                const SizedBox(height: 20),

                // Copyright line
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        loc.get('footer_copy'),
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                        ),
                      ),
                    ),
                    Text(
                      'v1.0.0',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _FooterLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialIconButton extends StatelessWidget {
  final dynamic icon;
  final String tooltip;
  final VoidCallback onTap;

  const _SocialIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
            ),
          ),
          child: AppIcon(
            icon,
            size: 16,
            color: accent,
          ),
        ),
      ),
    );
  }
}
