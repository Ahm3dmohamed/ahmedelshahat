import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/section_wrapper.dart';
import 'contact_cubit.dart';
import 'contact_form.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchUrl(String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return SectionWrapper(
      sectionKey: const ValueKey(AppConstants.contactSectionId),
      child: BlocProvider(
        create: (_) => ContactCubit(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              tag: loc.get('contact_tag'),
              title: loc.get('contact_title'),
              subtitle: loc.get('contact_subtitle'),
            ),
            const SizedBox(height: 48),

            LayoutBuilder(
              builder: (context, constraints) {
                if (context.isDesktop) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Quick Connect Info
                      Expanded(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _ContactInfoCard(
                              title: 'Email Direct',
                              subtitle: AppConstants.email,
                              icon: FontAwesomeIcons.envelope,
                              onTap: () => _launchUrl('mailto:${AppConstants.email}'),
                              isDark: isDark,
                              accent: accent,
                            ),
                            const SizedBox(height: 16),
                            _ContactInfoCard(
                              title: 'Phone / WhatsApp',
                              subtitle: AppConstants.formattedPhone,
                              icon: FontAwesomeIcons.phone,
                              onTap: () => _launchUrl('tel:${AppConstants.phone}'),
                              isDark: isDark,
                              accent: accent,
                            ),
                            const SizedBox(height: 16),
                            _ContactInfoCard(
                              title: 'GitHub Profile',
                              subtitle: 'github.com/Ahm3dmohamed',
                              icon: FontAwesomeIcons.github,
                              onTap: () => _launchUrl(AppConstants.githubUrl),
                              isDark: isDark,
                              accent: accent,
                            ),
                            const SizedBox(height: 16),
                            _ContactInfoCard(
                              title: 'Download Resume / CV',
                              subtitle: 'flowcv.me/ahmed-mohamed',
                              icon: FontAwesomeIcons.filePdf,
                              onTap: () => _launchUrl(AppConstants.flowCvUrl),
                              isDark: isDark,
                              accent: accent,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 48),

                      // Right Interactive Form
                      Expanded(
                        flex: 7,
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                            ),
                          ),
                          child: const ContactForm(),
                        ),
                      ),
                    ],
                  );
                }

                // Mobile & Tablet View
                return Column(
                  children: [
                    _ContactInfoCard(
                      title: 'Email Direct',
                      subtitle: AppConstants.email,
                      icon: FontAwesomeIcons.envelope,
                      onTap: () => _launchUrl('mailto:${AppConstants.email}'),
                      isDark: isDark,
                      accent: accent,
                    ),
                    const SizedBox(height: 12),
                    _ContactInfoCard(
                      title: 'Phone / WhatsApp',
                      subtitle: AppConstants.formattedPhone,
                      icon: FontAwesomeIcons.phone,
                      onTap: () => _launchUrl('tel:${AppConstants.phone}'),
                      isDark: isDark,
                      accent: accent,
                    ),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: const ContactForm(),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactInfoCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final dynamic icon;
  final VoidCallback onTap;
  final bool isDark;
  final Color accent;

  const _ContactInfoCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.isDark,
    required this.accent,
  });

  @override
  State<_ContactInfoCard> createState() => _ContactInfoCardState();
}

class _ContactInfoCardState extends State<_ContactInfoCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _isHovered
                ? widget.accent.withOpacity(widget.isDark ? 0.12 : 0.08)
                : (widget.isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF)),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered ? widget.accent : (widget.isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0)),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: widget.accent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AppIcon(widget.icon, size: 18, color: widget.accent),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 13,
                        color: widget.isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      widget.subtitle,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: widget.isDark ? Colors.white : const Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: _isHovered ? widget.accent : Colors.transparent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
