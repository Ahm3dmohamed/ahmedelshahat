import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/tech_badge.dart';
import '../domain/project_model.dart';
import 'case_study_modal.dart';

class ProjectCard extends StatefulWidget {
  final ProjectModel project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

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
    final hasScreenshots = widget.project.screenshots.isNotEmpty;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openCaseStudy(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHovered ? accent : (isDark ? const Color(0xFF26334D) : const Color(0xFFE2E8F0)),
              width: _isHovered ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: _isHovered ? 0.15 : 0.05),
                blurRadius: _isHovered ? 18 : 8,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Banner (Screenshot strip or Decorative Gradient Header)
              SizedBox(
                height: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: hasScreenshots
                      ? Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                gradient: widget.project.accentGradient,
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            ListView.separated(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.all(6),
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: widget.project.screenshots.take(4).length,
                              separatorBuilder: (context, index) => const SizedBox(width: 6),
                              itemBuilder: (context, index) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    widget.project.screenshots[index],
                                    height: 88,
                                    width: 52,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      width: 52,
                                      height: 88,
                                      color: Colors.white.withValues(alpha: 0.1),
                                    ),
                                  ),
                                );
                              },
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              bottom: 0,
                              width: 48,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.transparent, Colors.black.withValues(alpha: 0.6)],
                                  ),
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(12),
                                    bottomRight: Radius.circular(12),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    '+${widget.project.screenshots.length - 3}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Container(
                          decoration: BoxDecoration(
                            gradient: widget.project.accentGradient,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                right: -10,
                                bottom: -10,
                                child: Opacity(
                                  opacity: 0.2,
                                  child: AppIcon(
                                    widget.project.icon,
                                    size: 80,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: AppIcon(
                                        widget.project.icon,
                                        size: 22,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        widget.project.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 16),

              // Title & Subtitle
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.project.title,
                          style: AppTypography.getTitle(
                            isDark: isDark,
                            isArabic: isArabic,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.project.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _isHovered
                          ? accent.withValues(alpha: 0.15)
                          : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9)),
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(
                      FontAwesomeIcons.arrowUpRightFromSquare,
                      size: 12,
                      color: _isHovered ? accent : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Description
              Expanded(
                child: Text(
                  widget.project.shortDescription,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.getBody(
                    isDark: isDark,
                    isArabic: isArabic,
                    fontSize: 13,
                    isSecondary: true,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Tech Badges snippet (top 3)
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: widget.project.techStack
                    .take(3)
                    .map((tech) => TechBadge(label: tech, accentColor: accent))
                    .toList(),
              ),
              const SizedBox(height: 12),

              // Action text link
              Row(
                children: [
                  Text(
                    loc.get('btn_case_study'),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 14,
                    color: accent,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
