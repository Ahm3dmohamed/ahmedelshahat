import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/tech_badge.dart';

class TrustStripSection extends StatelessWidget {
  const TrustStripSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final loc = AppLocalizations.of(context);
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    final items = [
      {'label': loc.get('trust_clean_arch'), 'icon': FontAwesomeIcons.layerGroup},
      {'label': loc.get('trust_bloc'), 'icon': FontAwesomeIcons.cubes},
      {'label': loc.get('trust_firebase'), 'icon': FontAwesomeIcons.fire},
      {'label': loc.get('trust_rest_api'), 'icon': FontAwesomeIcons.networkWired},
      {'label': loc.get('trust_responsive'), 'icon': FontAwesomeIcons.mobileScreenButton},
      {'label': loc.get('trust_ai'), 'icon': FontAwesomeIcons.robot},
      {'label': loc.get('trust_payments'), 'icon': FontAwesomeIcons.creditCard},
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 24,
        horizontal: context.isDesktop ? 64 : 20,
      ),
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF111827) : const Color(0xFFF1F5F9)),
        border: Border.symmetric(
          horizontal: BorderSide(
            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
            width: 1,
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 14,
            runSpacing: 14,
            children: items.map((item) {
              return TechBadge(
                label: item['label'] as String,
                icon: item['icon'],
                accentColor: accent,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
