import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/section_wrapper.dart';
import '../data/projects_data.dart';
import '../domain/project_model.dart';
import 'featured_aoun_card.dart';
import 'project_card.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectCategory _selectedCategory = ProjectCategory.all;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    final flagshipProject = ProjectsData.projects.firstWhere((p) => p.isFlagship);
    final otherProjects = ProjectsData.projects.where((p) => !p.isFlagship).toList();

    final filteredProjects = _selectedCategory == ProjectCategory.all
        ? otherProjects
        : otherProjects.where((p) => p.category == _selectedCategory).toList();

    return SectionWrapper(
      sectionKey: const ValueKey(AppConstants.projectsSectionId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            tag: loc.get('proj_tag'),
            title: loc.get('proj_title'),
          ),
          const SizedBox(height: 36),

          // Filter Category Tabs
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _FilterTab(
                label: loc.get('filter_all'),
                isSelected: _selectedCategory == ProjectCategory.all,
                onTap: () => setState(() => _selectedCategory = ProjectCategory.all),
              ),
              _FilterTab(
                label: loc.get('filter_healthcare'),
                isSelected: _selectedCategory == ProjectCategory.healthcare,
                onTap: () => setState(() => _selectedCategory = ProjectCategory.healthcare),
              ),
              _FilterTab(
                label: loc.get('filter_ecommerce'),
                isSelected: _selectedCategory == ProjectCategory.ecommerce,
                onTap: () => setState(() => _selectedCategory = ProjectCategory.ecommerce),
              ),
              _FilterTab(
                label: loc.get('filter_mobile'),
                isSelected: _selectedCategory == ProjectCategory.mobile,
                onTap: () => setState(() => _selectedCategory = ProjectCategory.mobile),
              ),
            ],
          ),
          const SizedBox(height: 40),

          // Flagship Spotlight (Aoun)
          FeaturedAounCard(project: flagshipProject),
          const SizedBox(height: 36),

          // Other Projects Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredProjects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: context.isDesktop ? 3 : (context.isTablet ? 2 : 1),
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              mainAxisExtent: 470,
            ),
            itemBuilder: (context, index) {
              return ProjectCard(project: filteredProjects[index]);
            },
          ),
        ],
      ),
    );
  }
}

class _FilterTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? accent
                : (isDark ? const Color(0xFF111827) : const Color(0xFFF1F5F9)),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected ? accent : (isDark ? const Color(0xFF26334D) : const Color(0xFFE2E8F0)),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? const Color(0xFF090D16)
                  : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569)),
            ),
          ),
        ),
      ),
    );
  }
}
