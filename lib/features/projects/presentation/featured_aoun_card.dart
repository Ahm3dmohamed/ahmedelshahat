import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../core/widgets/tech_badge.dart';
import '../domain/project_model.dart';
import 'case_study_modal.dart';

class FeaturedAounCard extends StatefulWidget {
  final ProjectModel project;

  const FeaturedAounCard({
    super.key,
    required this.project,
  });

  @override
  State<FeaturedAounCard> createState() => _FeaturedAounCardState();
}

class _FeaturedAounCardState extends State<FeaturedAounCard> {
  bool _isHovered = false;
  int _selectedScreenshot = 0;

  Future<void> _launchUrl(String? urlString) async {
    if (urlString == null || urlString.isEmpty) return;
    final Uri uri = Uri.parse(urlString);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _openCaseStudy(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => CaseStudyModal(project: widget.project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);
    final screenshots = widget.project.screenshots;
    final hasScreenshots = screenshots.isNotEmpty;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _isHovered ? accent : (isDark ? const Color(0xFF26334D) : const Color(0xFFE2E8F0)),
            width: _isHovered ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: _isHovered ? 0.20 : 0.08),
              blurRadius: _isHovered ? 24 : 12,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Flagship Tag Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B35).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFFF6B35)),
                  ),
                  child: Row(
                    children: [
                      const AppIcon(FontAwesomeIcons.award, size: 14, color: Color(0xFFFF6B35)),
                      const SizedBox(width: 8),
                      Text(
                        loc.get('flagship_badge'),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFFFF6B35),
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: widget.project.accentGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: AppIcon(widget.project.icon, color: Colors.white, size: 22),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Title & Subtitle
            Text(
              widget.project.title,
              style: AppTypography.getHeading(
                isDark: isDark,
                isArabic: isArabic,
                fontSize: 32,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.project.subtitle,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: accent,
              ),
            ),
            const SizedBox(height: 14),

            // Description
            Text(
              widget.project.shortDescription,
              style: AppTypography.getBody(
                isDark: isDark,
                isArabic: isArabic,
                fontSize: 16,
                isSecondary: true,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 24),

            // ── SCREENSHOT GALLERY ──
            if (hasScreenshots) ...[
              Row(
                children: [
                  AppIcon(FontAwesomeIcons.images, size: 14, color: accent),
                  const SizedBox(width: 8),
                  Text(
                    'App Screenshots',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${screenshots.length} screens',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Main Screenshot Display
              Container(
                height: 280,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: isDark ? const Color(0xFF0D1117) : const Color(0xFFF1F5F9),
                  border: Border.all(
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    screenshots[_selectedScreenshot],
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: progress.expectedTotalBytes != null
                              ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                              : null,
                          color: accent,
                          strokeWidth: 2,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: AppIcon(FontAwesomeIcons.image, size: 32, color: accent.withValues(alpha: 0.4)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Thumbnail Strip
              SizedBox(
                height: 68,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: screenshots.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final isSelected = index == _selectedScreenshot;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedScreenshot = index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 52,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected ? accent : Colors.transparent,
                            width: 2,
                          ),
                          boxShadow: isSelected
                              ? [BoxShadow(color: accent.withValues(alpha: 0.4), blurRadius: 8)]
                              : [],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            screenshots[index],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                              child: AppIcon(FontAwesomeIcons.image, size: 16, color: accent.withValues(alpha: 0.5)),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],

            // Tech Stack Pills
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: widget.project.techStack
                  .map((tech) => TechBadge(label: tech, accentColor: accent))
                  .toList(),
            ),
            const SizedBox(height: 28),
            const Divider(),
            const SizedBox(height: 20),

            // CTAs
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                PrimaryButton(
                  label: loc.get('btn_case_study'),
                  icon: FontAwesomeIcons.bookOpen,
                  onPressed: () => _openCaseStudy(context),
                ),
                SecondaryButton(
                  label: loc.get('btn_github'),
                  icon: FontAwesomeIcons.github,
                  onPressed: () => _launchUrl(widget.project.githubUrl),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
