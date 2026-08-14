import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../core/widgets/section_wrapper.dart';
import 'architecture_visual.dart';

class HeroSection extends StatelessWidget {
  final Function(String sectionId) onNavTap;

  const HeroSection({
    super.key,
    required this.onNavTap,
  });

  Future<void> _downloadCv() async {
    final Uri uri = Uri.parse(AppConstants.flowCvUrl);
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

    return SectionWrapper(
      sectionKey: const ValueKey(AppConstants.heroSectionId),
      verticalPadding: context.isDesktop ? 80 : 40,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Left Content Column
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Position Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: accent.withOpacity(isDark ? 0.15 : 0.08),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: accent.withOpacity(0.4),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            loc.get('hero_badge'),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: accent,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Main Headline
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${loc.get('hero_title_1')}\n',
                            style: AppTypography.getDisplay(
                              isDark: isDark,
                              isArabic: isArabic,
                              fontSize: context.isDesktop ? 48 : (context.isTablet ? 38 : 30),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextSpan(
                            text: loc.get('hero_title_2'),
                            style: AppTypography.getDisplay(
                              isDark: isDark,
                              isArabic: isArabic,
                              fontSize: context.isDesktop ? 48 : (context.isTablet ? 38 : 30),
                              fontWeight: FontWeight.w900,
                            ).copyWith(
                              foreground: Paint()
                                ..shader = (isDark
                                        ? darkHeroGradient
                                        : lightHeroGradient)
                                    .createShader(
                                  const Rect.fromLTWH(0.0, 0.0, 400.0, 70.0),
                                ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Supporting Engineering Intro Text
                    Text(
                      loc.get('hero_subtitle'),
                      style: AppTypography.getBody(
                        isDark: isDark,
                        isArabic: isArabic,
                        fontSize: context.isDesktop ? 17 : 15,
                        isSecondary: true,
                      ),
                    ),
                    const SizedBox(height: 36),

                    // Action CTAs
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        PrimaryButton(
                          label: loc.get('cta_view_work'),
                          icon: FontAwesomeIcons.briefcase,
                          onPressed: () => onNavTap(AppConstants.projectsSectionId),
                        ),
                        SecondaryButton(
                          label: loc.get('cta_contact'),
                          icon: FontAwesomeIcons.paperPlane,
                          onPressed: () => onNavTap(AppConstants.contactSectionId),
                        ),
                        OutlinedButton.icon(
                          onPressed: _downloadCv,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                            side: BorderSide(color: accent.withOpacity(0.5)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: AppIcon(FontAwesomeIcons.download, size: 15, color: accent),
                          label: Text(
                            loc.get('cta_download_cv'),
                            style: TextStyle(
                              color: accent,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Right Visual (Desktop & Tablet)
              if (!context.isMobile) ...[
                const SizedBox(width: 48),
                Expanded(
                  flex: 5,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440, maxHeight: 440),
                    child: const ArchitectureVisual(),
                  ),
                ),
              ],
            ],
          ),

          // Mobile Architecture Visual stacked below
          if (context.isMobile) ...[
            const SizedBox(height: 48),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320, maxHeight: 320),
              child: const ArchitectureVisual(),
            ),
          ],
        ],
      ),
    );
  }

  static const LinearGradient darkHeroGradient = LinearGradient(
    colors: [Color(0xFF00F2FE), Color(0xFF4FACFE), Color(0xFF6366F1)],
  );

  static const LinearGradient lightHeroGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF0284C7), Color(0xFF4F46E5)],
  );
}
