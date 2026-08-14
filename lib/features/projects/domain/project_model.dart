import 'package:flutter/material.dart';

enum ProjectCategory { all, featured, mobile, ecommerce, healthcare }

class ProjectModel {
  final String id;
  final String title;
  final String subtitle;
  final String shortDescription;
  final String problem;
  final String solution;
  final String architectureOverview;
  final List<String> keyFeatures;
  final List<String> techStack;
  final ProjectCategory category;
  final bool isFlagship;
  final String? githubUrl;
  final String? liveUrl;
  final dynamic icon;
  final LinearGradient accentGradient;
  // Real screenshot URLs from GitHub raw content
  final List<String> screenshots;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.shortDescription,
    required this.problem,
    required this.solution,
    required this.architectureOverview,
    required this.keyFeatures,
    required this.techStack,
    required this.category,
    this.isFlagship = false,
    this.githubUrl,
    this.liveUrl,
    required this.icon,
    required this.accentGradient,
    this.screenshots = const [],
  });
}
