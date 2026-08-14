import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_cubit.dart';

class PrincipleCard extends StatefulWidget {
  final String number;
  final String title;
  final String description;

  const PrincipleCard({
    super.key,
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  State<PrincipleCard> createState() => _PrincipleCardState();
}

class _PrincipleCardState extends State<PrincipleCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _isHovered
              ? (isDark ? const Color(0xFF1E293B) : const Color(0xFFFFFFFF))
              : (isDark ? const Color(0xFF111827) : const Color(0xFFF8FAFC)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? accent : (isDark ? const Color(0xFF26334D) : const Color(0xFFE2E8F0)),
            width: _isHovered ? 1.5 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: accent.withOpacity(0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.number,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: accent,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.title,
              style: AppTypography.getTitle(
                isDark: isDark,
                isArabic: isArabic,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.description,
              style: AppTypography.getBody(
                isDark: isDark,
                isArabic: isArabic,
                fontSize: 14,
                isSecondary: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
