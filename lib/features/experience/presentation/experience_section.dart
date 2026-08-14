import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/section_wrapper.dart';
import 'timeline_card.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    return SectionWrapper(
      sectionKey: const ValueKey(AppConstants.experienceSectionId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            tag: loc.get('exp_tag'),
            title: loc.get('exp_title'),
          ),
          const SizedBox(height: 48),

          // Experience Timeline Cards
          TimelineCard(
            title: loc.get('exp_cs_academy_title'),
            organization: loc.get('exp_cs_academy_org'),
            period: loc.get('exp_cs_academy_period'),
            bulletPoints: [
              loc.get('exp_cs_academy_desc_1'),
              loc.get('exp_cs_academy_desc_2'),
            ],
          ),
          TimelineCard(
            title: loc.get('exp_route_title'),
            organization: loc.get('exp_route_org'),
            period: loc.get('exp_route_period'),
            bulletPoints: [
              loc.get('exp_route_desc_1'),
              loc.get('exp_route_desc_2'),
            ],
            isLast: true,
          ),
        ],
      ),
    );
  }
}
