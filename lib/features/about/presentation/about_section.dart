import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/section_wrapper.dart';
import 'principle_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);

    return SectionWrapper(
      sectionKey: const ValueKey(AppConstants.aboutSectionId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            tag: loc.get('about_tag'),
            title: loc.get('about_title'),
          ),
          const SizedBox(height: 48),

          // Split Layout: Left Bio / Right Principles Cards
          LayoutBuilder(
            builder: (context, constraints) {
              if (context.isDesktop) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Bio Column
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loc.get('about_intro_1'),
                            style: AppTypography.getBody(
                              isDark: isDark,
                              isArabic: isArabic,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            loc.get('about_intro_2'),
                            style: AppTypography.getBody(
                              isDark: isDark,
                              isArabic: isArabic,
                              fontSize: 16,
                              isSecondary: true,
                              height: 1.65,
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Location & Contact Quick Pill
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF111827) : const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.location_on_outlined, size: 22, color: Color(0xFF00F2FE)),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Based in',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                                      ),
                                    ),
                                    Text(
                                      AppConstants.location,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : const Color(0xFF0F172A),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 48),

                    // Right Principles Grid
                    Expanded(
                      flex: 7,
                      child: GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 18,
                        crossAxisSpacing: 18,
                        childAspectRatio: 1.25,
                        children: [
                          PrincipleCard(
                            number: '01 — ARCHITECTURE',
                            title: loc.get('principle_1_title'),
                            description: loc.get('principle_1_desc'),
                          ),
                          PrincipleCard(
                            number: '02 — STATE MANAGEMENT',
                            title: loc.get('principle_2_title'),
                            description: loc.get('principle_2_desc'),
                          ),
                          PrincipleCard(
                            number: '03 — ADAPTIVE UI',
                            title: loc.get('principle_3_title'),
                            description: loc.get('principle_3_desc'),
                          ),
                          PrincipleCard(
                            number: '04 — BACKEND INTEGRATION',
                            title: loc.get('principle_4_title'),
                            description: loc.get('principle_4_desc'),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }

              // Mobile & Tablet Stacked Layout
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    loc.get('about_intro_1'),
                    style: AppTypography.getBody(
                      isDark: isDark,
                      isArabic: isArabic,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    loc.get('about_intro_2'),
                    style: AppTypography.getBody(
                      isDark: isDark,
                      isArabic: isArabic,
                      fontSize: 15,
                      isSecondary: true,
                    ),
                  ),
                  const SizedBox(height: 32),
                  PrincipleCard(
                    number: '01 — ARCHITECTURE',
                    title: loc.get('principle_1_title'),
                    description: loc.get('principle_1_desc'),
                  ),
                  const SizedBox(height: 14),
                  PrincipleCard(
                    number: '02 — STATE MANAGEMENT',
                    title: loc.get('principle_2_title'),
                    description: loc.get('principle_2_desc'),
                  ),
                  const SizedBox(height: 14),
                  PrincipleCard(
                    number: '03 — ADAPTIVE UI',
                    title: loc.get('principle_3_title'),
                    description: loc.get('principle_3_desc'),
                  ),
                  const SizedBox(height: 14),
                  PrincipleCard(
                    number: '04 — BACKEND INTEGRATION',
                    title: loc.get('principle_4_title'),
                    description: loc.get('principle_4_desc'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
