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

class CaseStudyModal extends StatefulWidget {
  final ProjectModel project;

  const CaseStudyModal({
    super.key,
    required this.project,
  });

  @override
  State<CaseStudyModal> createState() => _CaseStudyModalState();
}

class _CaseStudyModalState extends State<CaseStudyModal> {
  int _selectedScreen = 0;

  Future<void> _launchUrl(String? urlString) async {
    if (urlString == null || urlString.isEmpty) return;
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
    final screenshots = widget.project.screenshots;
    final hasScreenshots = screenshots.isNotEmpty;

    return Dialog(
      backgroundColor: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000, maxHeight: 820),
        child: Column(
          children: [
            // Modal Header Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border(
                  bottom: BorderSide(
                    color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: widget.project.accentGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: AppIcon(widget.project.icon, size: 20, color: Colors.white),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.project.title,
                          style: AppTypography.getTitle(
                            isDark: isDark,
                            isArabic: isArabic,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          widget.project.subtitle,
                          style: TextStyle(
                            fontSize: 13,
                            color: accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hasScreenshots) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: accent.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppIcon(FontAwesomeIcons.images, size: 12, color: accent),
                          const SizedBox(width: 6),
                          Text(
                            '${screenshots.length} screens',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: accent),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 24),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Scrollable Case Study Body
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left: Text content
                  Expanded(
                    flex: hasScreenshots ? 5 : 10,
                    child: ListView(
                      padding: const EdgeInsets.all(28),
                      children: [
                        // Flagship Badge if applicable
                        if (widget.project.isFlagship) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF6B35).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: const Color(0xFFFF6B35)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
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
                          const SizedBox(height: 20),
                        ],

                        _SectionBlock(
                          title: loc.get('modal_overview'),
                          icon: FontAwesomeIcons.circleInfo,
                          content: widget.project.shortDescription,
                          isDark: isDark,
                          isArabic: isArabic,
                        ),
                        const SizedBox(height: 24),

                        _SectionBlock(
                          title: loc.get('modal_problem'),
                          icon: FontAwesomeIcons.triangleExclamation,
                          content: widget.project.problem,
                          isDark: isDark,
                          isArabic: isArabic,
                        ),
                        const SizedBox(height: 24),

                        _SectionBlock(
                          title: loc.get('modal_solution'),
                          icon: FontAwesomeIcons.lightbulb,
                          content: widget.project.solution,
                          isDark: isDark,
                          isArabic: isArabic,
                        ),
                        const SizedBox(height: 24),

                        _SectionBlock(
                          title: loc.get('modal_architecture'),
                          icon: FontAwesomeIcons.sitemap,
                          content: widget.project.architectureOverview,
                          isDark: isDark,
                          isArabic: isArabic,
                        ),
                        const SizedBox(height: 24),

                        // Key Features
                        Text(
                          loc.get('modal_features'),
                          style: AppTypography.getTitle(
                            isDark: isDark,
                            isArabic: isArabic,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...widget.project.keyFeatures.map(
                          (feature) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.check_circle_rounded, size: 18, color: accent),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    feature,
                                    style: AppTypography.getBody(
                                      isDark: isDark,
                                      isArabic: isArabic,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Tech Stack Badges
                        Text(
                          loc.get('modal_tech_stack'),
                          style: AppTypography.getTitle(
                            isDark: isDark,
                            isArabic: isArabic,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: widget.project.techStack
                              .map((tech) => TechBadge(label: tech, accentColor: accent))
                              .toList(),
                        ),
                      ],
                    ),
                  ),

                  // Right: Screenshot Gallery Panel
                  if (hasScreenshots) ...[
                    VerticalDivider(
                      width: 1,
                      color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                    ),
                    SizedBox(
                      width: 280,
                      child: Column(
                        children: [
                          // Gallery Header
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF0D1117) : const Color(0xFFF8FAFC),
                              border: Border(
                                bottom: BorderSide(
                                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                AppIcon(FontAwesomeIcons.mobileScreen, size: 14, color: accent),
                                const SizedBox(width: 8),
                                Text(
                                  'Screenshots',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: accent,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Main Image
                          Expanded(
                            child: Container(
                              color: isDark ? const Color(0xFF0D1117) : const Color(0xFFF1F5F9),
                              child: Image.network(
                                screenshots[_selectedScreen],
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

                          // Thumbnail Grid
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF0D1117) : const Color(0xFFF1F5F9),
                              border: Border(
                                top: BorderSide(
                                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                                ),
                              ),
                            ),
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: List.generate(screenshots.length, (index) {
                                final isSelected = index == _selectedScreen;
                                return GestureDetector(
                                  onTap: () => setState(() => _selectedScreen = index),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 180),
                                    width: 40,
                                    height: 68,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: isSelected ? accent : Colors.transparent,
                                        width: 2,
                                      ),
                                      boxShadow: isSelected
                                          ? [BoxShadow(color: accent.withValues(alpha: 0.5), blurRadius: 6)]
                                          : [],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: Image.network(
                                        screenshots[index],
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) => Container(
                                          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Modal Footer CTAs
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                border: Border(
                  top: BorderSide(
                    color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (widget.project.githubUrl != null) ...[
                    SecondaryButton(
                      label: loc.get('btn_github'),
                      icon: FontAwesomeIcons.github,
                      onPressed: () => _launchUrl(widget.project.githubUrl),
                    ),
                    const SizedBox(width: 12),
                  ],
                  PrimaryButton(
                    label: 'Close',
                    onPressed: () => Navigator.pop(context),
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

class _SectionBlock extends StatelessWidget {
  final String title;
  final dynamic icon;
  final String content;
  final bool isDark;
  final bool isArabic;

  const _SectionBlock({
    required this.title,
    required this.icon,
    required this.content,
    required this.isDark,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppIcon(icon, size: 16, color: accent),
            const SizedBox(width: 8),
            Text(
              title,
              style: AppTypography.getTitle(
                isDark: isDark,
                isArabic: isArabic,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: AppTypography.getBody(
            isDark: isDark,
            isArabic: isArabic,
            fontSize: 15,
            isSecondary: true,
          ),
        ),
      ],
    );
  }
}
