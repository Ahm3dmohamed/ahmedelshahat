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
import '../../../core/widgets/tech_badge.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    final skillCategories = [
      {
        'categoryKey': 'cat_languages',
        'icon': FontAwesomeIcons.code,
        'skills': ['Dart', 'Flutter', 'Git', 'GitHub'],
      },
      {
        'categoryKey': 'cat_architecture',
        'icon': FontAwesomeIcons.layerGroup,
        'skills': ['Clean Architecture', 'MVVM', 'BLoC / Cubit', 'Provider', 'SOLID Principles', 'setState'],
      },
      {
        'categoryKey': 'cat_ui',
        'icon': FontAwesomeIcons.mobileScreenButton,
        'skills': ['Responsive UI', 'Adaptive Layouts', 'Custom Widgets', 'Theme Management', 'Material 3'],
      },
      {
        'categoryKey': 'cat_backend',
        'icon': FontAwesomeIcons.cloud,
        'skills': [
          'Firebase Auth',
          'Cloud Firestore',
          'Cloud Messaging (FCM)',
          'RESTful APIs',
          'JSON Parsing',
        ],
      },
      {
        'categoryKey': 'cat_payments',
        'icon': FontAwesomeIcons.creditCard,
        'skills': ['Stripe Gateway', 'PayPal Integration', 'Payment Workflows'],
      },
      {
        'categoryKey': 'cat_tools',
        'icon': FontAwesomeIcons.gitAlt,
        'skills': ['Git Branching', 'Pull Requests', 'Conflict Resolution', 'DevTools'],
      },
    ];

    return SectionWrapper(
      sectionKey: const ValueKey(AppConstants.skillsSectionId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            tag: loc.get('skills_tag'),
            title: loc.get('skills_title'),
          ),
          const SizedBox(height: 48),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: skillCategories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: context.isDesktop ? 3 : (context.isTablet ? 2 : 1),
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              mainAxisExtent: 290,
            ),
            itemBuilder: (context, index) {
              final cat = skillCategories[index];
              final categoryName = loc.get(cat['categoryKey'] as String);
              final icon = cat['icon'];
              final skills = cat['skills'] as List<String>;

              return Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: AppIcon(icon, size: 18, color: accent),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            categoryName,
                            style: AppTypography.getTitle(
                              isDark: isDark,
                              isArabic: isArabic,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Divider(),
                    const SizedBox(height: 14),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: skills
                          .map((skill) => TechBadge(label: skill, accentColor: accent))
                          .toList(),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
