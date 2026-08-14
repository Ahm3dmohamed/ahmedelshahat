import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/section_wrapper.dart';
import 'architecture_diagram.dart';

class WorkflowSection extends StatelessWidget {
  const WorkflowSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    final steps = [
      {
        'num': '01',
        'title': loc.get('step_1'),
        'desc': loc.get('step_1_desc'),
        'icon': FontAwesomeIcons.lightbulb,
      },
      {
        'num': '02',
        'title': loc.get('step_2'),
        'desc': loc.get('step_2_desc'),
        'icon': FontAwesomeIcons.sitemap,
      },
      {
        'num': '03',
        'title': loc.get('step_3'),
        'desc': loc.get('step_3_desc'),
        'icon': FontAwesomeIcons.palette,
      },
      {
        'num': '04',
        'title': loc.get('step_4'),
        'desc': loc.get('step_4_desc'),
        'icon': FontAwesomeIcons.code,
      },
      {
        'num': '05',
        'title': loc.get('step_5'),
        'desc': loc.get('step_5_desc'),
        'icon': FontAwesomeIcons.link,
      },
      {
        'num': '06',
        'title': loc.get('step_6'),
        'desc': loc.get('step_6_desc'),
        'icon': FontAwesomeIcons.vial,
      },
      {
        'num': '07',
        'title': loc.get('step_7'),
        'desc': loc.get('step_7_desc'),
        'icon': FontAwesomeIcons.bolt,
      },
      {
        'num': '08',
        'title': loc.get('step_8'),
        'desc': loc.get('step_8_desc'),
        'icon': FontAwesomeIcons.paperPlane,
      },
    ];

    return SectionWrapper(
      sectionKey: const ValueKey(AppConstants.engineeringSectionId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            tag: loc.get('eng_tag'),
            title: loc.get('eng_title'),
          ),
          const SizedBox(height: 48),

          LayoutBuilder(
            builder: (context, constraints) {
              if (context.isDesktop) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left 8-Step Pipeline
                    Expanded(
                      flex: 6,
                      child: GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.4,
                        children: steps.map((step) {
                          return _WorkflowCard(
                            stepNumber: step['num'] as String,
                            title: step['title'] as String,
                            description: step['desc'] as String,
                            icon: step['icon'],
                            isDark: isDark,
                            isArabic: isArabic,
                            accent: accent,
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(width: 36),

                    // Right Architecture Layer Diagram
                    const Expanded(
                      flex: 6,
                      child: ArchitectureDiagram(),
                    ),
                  ],
                );
              }

              // Mobile / Tablet View
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GridView.count(
                    crossAxisCount: context.isTablet ? 2 : 1,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: context.isTablet ? 1.4 : 1.8,
                    children: steps.map((step) {
                      return _WorkflowCard(
                        stepNumber: step['num'] as String,
                        title: step['title'] as String,
                        description: step['desc'] as String,
                        icon: step['icon'],
                        isDark: isDark,
                        isArabic: isArabic,
                        accent: accent,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 40),
                  const ArchitectureDiagram(),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _WorkflowCard extends StatelessWidget {
  final String stepNumber;
  final String title;
  final String description;
  final dynamic icon;
  final bool isDark;
  final bool isArabic;
  final Color accent;

  const _WorkflowCard({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.icon,
    required this.isDark,
    required this.isArabic,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                stepNumber,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: accent,
                ),
              ),
              AppIcon(icon, size: 16, color: accent.withValues(alpha: 0.8)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: AppTypography.getTitle(
              isDark: isDark,
              isArabic: isArabic,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.getBody(
                isDark: isDark,
                isArabic: isArabic,
                fontSize: 13,
                isSecondary: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
