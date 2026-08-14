import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/language_cubit.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/app_navbar.dart';
import '../../../core/widgets/footer.dart';
import '../../about/presentation/about_section.dart';
import '../../contact/presentation/contact_section.dart';
import '../../education/presentation/education_section.dart';
import '../../engineering/presentation/workflow_section.dart';
import '../../experience/presentation/experience_section.dart';
import '../../hero/presentation/hero_section.dart';
import '../../projects/presentation/projects_section.dart';
import '../../skills/presentation/skills_section.dart';
import '../../trust_strip/presentation/trust_strip_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  String _activeSection = AppConstants.heroSectionId;

  final Map<String, GlobalKey> _sectionKeys = {
    AppConstants.heroSectionId: GlobalKey(),
    AppConstants.aboutSectionId: GlobalKey(),
    AppConstants.experienceSectionId: GlobalKey(),
    AppConstants.projectsSectionId: GlobalKey(),
    AppConstants.skillsSectionId: GlobalKey(),
    AppConstants.engineeringSectionId: GlobalKey(),
    AppConstants.educationSectionId: GlobalKey(),
    AppConstants.contactSectionId: GlobalKey(),
  };

  void _scrollToSection(String sectionId) {
    setState(() => _activeSection = sectionId);
    final key = _sectionKeys[sectionId];
    if (key != null && key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final isArabic = context.watch<LanguageCubit>().isArabic;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: isDark ? const Color(0xFF090D16) : const Color(0xFFF8FAFC),
        appBar: AppNavbar(
          onNavTap: _scrollToSection,
          activeSection: _activeSection,
        ),
        drawer: AppDrawer(
          onNavTap: _scrollToSection,
          activeSection: _activeSection,
        ),
        endDrawer: isArabic
            ? AppDrawer(
                onNavTap: _scrollToSection,
                activeSection: _activeSection,
              )
            : null,
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              Container(key: _sectionKeys[AppConstants.heroSectionId]),
              HeroSection(onNavTap: _scrollToSection),
              const TrustStripSection(),
              Container(key: _sectionKeys[AppConstants.aboutSectionId]),
              const AboutSection(),
              Container(key: _sectionKeys[AppConstants.experienceSectionId]),
              const ExperienceSection(),
              Container(key: _sectionKeys[AppConstants.projectsSectionId]),
              const ProjectsSection(),
              Container(key: _sectionKeys[AppConstants.skillsSectionId]),
              const SkillsSection(),
              Container(key: _sectionKeys[AppConstants.engineeringSectionId]),
              const WorkflowSection(),
              Container(key: _sectionKeys[AppConstants.educationSectionId]),
              const EducationSection(),
              Container(key: _sectionKeys[AppConstants.contactSectionId]),
              const ContactSection(),
              Footer(onNavTap: _scrollToSection),
            ],
          ),
        ),
      ),
    );
  }
}
