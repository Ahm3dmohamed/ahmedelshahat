import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_icon.dart';

class ArchitectureDiagram extends StatelessWidget {
  const ArchitectureDiagram({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    final layers = [
      {
        'title': loc.get('arch_presentation'),
        'sub': 'UI Widgets, Screens, Material Design 3',
        'icon': FontAwesomeIcons.desktop,
        'gradient': const LinearGradient(colors: [Color(0xFF00F2FE), Color(0xFF4FACFE)]),
      },
      {
        'title': loc.get('arch_bloc'),
        'sub': 'Cubit / BLoC State Streams & Events',
        'icon': FontAwesomeIcons.cubes,
        'gradient': const LinearGradient(colors: [Color(0xFF4FACFE), Color(0xFF6366F1)]),
      },
      {
        'title': loc.get('arch_domain'),
        'sub': 'Entities, UseCases, Business Logic Rules',
        'icon': FontAwesomeIcons.brain,
        'gradient': const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
      },
      {
        'title': loc.get('arch_repo'),
        'sub': 'Abstract Interfaces & Dependency Inversion',
        'icon': FontAwesomeIcons.handshake,
        'gradient': const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)]),
      },
      {
        'title': loc.get('arch_data'),
        'sub': 'Repositories Implementation, Data Sources, DTOs',
        'icon': FontAwesomeIcons.database,
        'gradient': const LinearGradient(colors: [Color(0xFFEC4899), Color(0xFFF43F5E)]),
      },
      {
        'title': loc.get('arch_external'),
        'sub': 'REST APIs (Dio/Retrofit), Firebase, Secure Storage',
        'icon': FontAwesomeIcons.cloud,
        'gradient': const LinearGradient(colors: [Color(0xFFF43F5E), Color(0xFFFF6B35)]),
      },
    ];

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111827) : const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIcon(FontAwesomeIcons.diagramProject, size: 20, color: accent),
              const SizedBox(width: 12),
              Text(
                loc.get('arch_diagram_title'),
                style: AppTypography.getTitle(
                  isDark: isDark,
                  isArabic: isArabic,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          ...List.generate(layers.length, (index) {
            final layer = layers[index];
            final title = layer['title'] as String;
            final sub = layer['sub'] as String;
            final icon = layer['icon'];
            final grad = layer['gradient'] as LinearGradient;
            final isLast = index == layers.length - 1;

            return Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: grad,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: AppIcon(icon, size: 18, color: Colors.white),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppTypography.getTitle(
                                isDark: isDark,
                                isArabic: isArabic,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              sub,
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isLast)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Icon(
                      Icons.arrow_downward_rounded,
                      size: 20,
                      color: accent.withOpacity(0.6),
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
