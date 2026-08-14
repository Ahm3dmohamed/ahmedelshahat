import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/constants/app_constants.dart';
import '../domain/project_model.dart';

class ProjectsData {
  static final List<ProjectModel> projects = [
    // 1. AOUN (Flagship Graduation Project)
    const ProjectModel(
      id: 'aoun',
      title: 'Aoun (عون)',
      subtitle: 'Intelligent AI-Powered Donation & Healthcare Platform',
      shortDescription:
          'AI-driven humanitarian donation and medical assistance platform built with Flutter and Clean Architecture. Integrates Groq Llama 3.3 for case matching, health symptom checking, Google Maps/OpenStreetMap, and secure giving.',
      problem:
          'Donors often struggle to discover verified medical and humanitarian donation cases near them, while beneficiaries need intelligent medical triage and fast aid discovery without complex administrative barriers.',
      solution:
          'Architected a cross-platform Flutter application backed by Groq Llama 3.3 AI. The app intelligently matches donors with verified cases, provides AI-guided symptom checking, displays interactive nearby healthcare maps via Google Maps & OpenStreetMap fallback, and stores sensitive user credentials with AES-256 encryption.',
      architectureOverview:
          'Domain-Driven Clean Architecture with feature-first organization. State managed via BLoC/Cubit. Networking powered by Dio + Retrofit with code-generated immutable models using Freezed & json_serializable.',
      keyFeatures: [
        'AI Case Matching via Groq Llama 3.3 model',
        'AI Health Assistant & Symptom consultation',
        'Interactive Google Maps & OpenStreetMap location engine',
        'Multi-category donations: Blood, Food, Medical, Clothes, Financial',
        'Native RTL/LTR English and Arabic localization',
        'AES-256 Encrypted Secure Storage for credentials',
      ],
      techStack: [
        'Flutter 3.x',
        'Dart',
        'Clean Architecture',
        'BLoC / Cubit',
        'Groq AI (Llama 3.3)',
        'Google Maps',
        'OpenStreetMap',
        'Dio & Retrofit',
        'AES-256 Storage',
        'Laravel API',
      ],
      category: ProjectCategory.healthcare,
      isFlagship: true,
      githubUrl: AppConstants.aounRepo,
      icon: FontAwesomeIcons.handHoldingHeart,
      accentGradient: LinearGradient(
        colors: [Color(0xFFFF6B35), Color(0xFFFF2D20)],
      ),
      screenshots: [
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/splash_logo.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/home.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/header.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/register.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/profile.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/request.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/chat_bot.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/equipment.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/room_bed.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/aoun/main/assets/img/body.png',
      ],
    ),

    // 2. DoctorHub
    const ProjectModel(
      id: 'doctorhub',
      title: 'DoctorHub',
      subtitle: 'Modern Healthcare & Doctor Appointment Mobile System',
      shortDescription:
          'Feature-rich healthcare application providing doctor discovery, appointment scheduling, specialty search, direct messaging, and personal medical record management built with Clean Architecture.',
      problem:
          'Patients face fragmented medical scheduling systems, lacks real-time appointment tracking, and struggle to discover verified local medical specialists across various disciplines.',
      solution:
          'Created DoctorHub using Flutter and Cubit state management. Designed a comprehensive healthcare dashboard with specialty category filtering, doctor reviews/experience badges, instant appointment scheduling (upcoming/completed/reschedule), and modern messaging interface.',
      architectureOverview:
          'Clean Architecture with strict separation of Presentation (Cubit UI), Domain (UseCases), and Data (Repositories & DTOs). Uses Material Design 3 design tokens and modular reusable UI widgets.',
      keyFeatures: [
        'Doctor Discovery & Specialty Search',
        'Interactive Appointment Booking & Rescheduling',
        'Doctor Profiles with Ratings, Experience & Schedules',
        'Real-time Messaging & Chat Conversation UI',
        'Personal Health Records & Diagnostic Test Results',
        'Multi-theme support with Material Design 3',
      ],
      techStack: [
        'Flutter 3.x',
        'Dart',
        'Clean Architecture',
        'BLoC / Cubit',
        'RESTful APIs',
        'Material Design 3',
        'JSON Parsing',
      ],
      category: ProjectCategory.healthcare,
      githubUrl: AppConstants.doctorHubRepo,
      icon: FontAwesomeIcons.stethoscope,
      accentGradient: LinearGradient(
        colors: [Color(0xFF02569B), Color(0xFF0175C2)],
      ),
      screenshots: [
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/splash_screen.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/login.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/register.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/home.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/search.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/recommendation_doctors.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/appointment.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/notifications.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/profile.png',
        'https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/settings.png',
      ],
    ),

    // 3. FreshCart (Freelance Project)
    const ProjectModel(
      id: 'freshcart',
      title: 'FreshCart',
      subtitle: 'Real-Time Grocery Market E-Commerce App',
      shortDescription:
          'Real-time e-commerce solution for browsing fresh produce, managing shopping cart items, authenticating via Firebase, and filtering produce with smooth UI transitions.',
      problem:
          'Online grocery shoppers expect instant search responsiveness, real-time cart state synchronization, and simple authentication without checkout friction.',
      solution:
          'Engineered FreshCart as a freelance e-commerce mobile product. Integrated Firebase Authentication for secure sign-in, BLoC for reactive shopping cart state, and custom category filter logic for fresh produce.',
      architectureOverview:
          'Layered Flutter architecture with BLoC state streams managing product quantity adjustments, discount coupon validation, and checkout flows.',
      keyFeatures: [
        'Firebase Authentication (Email & Password)',
        'Advanced state management using BLoC',
        'Dynamic product filtering & category browsing',
        'Real-time shopping cart calculation',
        'Smooth checkout navigation UI',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'BLoC',
        'Firebase Auth',
        'Cloud Firestore',
        'E-Commerce UI',
      ],
      category: ProjectCategory.ecommerce,
      githubUrl: AppConstants.githubUrl,
      icon: FontAwesomeIcons.basketShopping,
      accentGradient: LinearGradient(
        colors: [Color(0xFF10B981), Color(0xFF059669)],
      ),
    ),

    // 4. FloraMart
    const ProjectModel(
      id: 'floramart',
      title: 'FloraMart',
      subtitle: 'Offline Flower Store Shopping UI App',
      shortDescription:
          'Beautifully designed offline shopping interface for a flower boutique, utilizing local JSON parsing, elegant grid layouts, and high-performance UI components.',
      problem:
          'Retail flower shop applications require high visual elegance, instant offline responsiveness, and zero dependency on constant network connectivity for catalog browsing.',
      solution:
          'Built FloraMart focused on lightweight offline performance. Utilized local JSON data parsing for instant catalog rendering, custom grid layouts, and fluid micro-animations for floral arrangements.',
      architectureOverview:
          'Optimized Flutter UI architecture featuring const widget trees, local data repository pattern, and local cart state management.',
      keyFeatures: [
        'Local JSON data parsing for instant product rendering',
        'Elegant grid-based floral arrangement layout',
        'Fully offline operation with high performance',
        'Custom interactive cart management',
        'Responsive layout scaling across phone and tablet',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'Local JSON Parsing',
        'Offline Architecture',
        'Custom Grid UI',
      ],
      category: ProjectCategory.ecommerce,
      githubUrl: AppConstants.githubUrl,
      icon: FontAwesomeIcons.plantWilt,
      accentGradient: LinearGradient(
        colors: [Color(0xFFEC4899), Color(0xFFD946EF)],
      ),
    ),

    // 5. ShopSphere
    const ProjectModel(
      id: 'shopsphere',
      title: 'ShopSphere',
      subtitle: 'Mobile E-Commerce Shopping Experience',
      shortDescription:
          'Complete mobile shopping experience supporting product browsing, category filtering, cart management, REST API integration, and checkout UX.',
      problem:
          'Bridging complex web store backend APIs with fluid mobile touch interactions and category navigation.',
      solution:
          'Developed ShopSphere with custom UI components communicating directly with RESTful endpoints to display product catalog detail screens and cart state.',
      architectureOverview:
          'MVVM pattern with Provider state management and Dio REST client integration.',
      keyFeatures: [
        'REST API integration with custom UI components',
        'Product detail screens with image carousels',
        'Category filtering & checkout flow',
        'Local data caching & network error handling',
      ],
      techStack: ['Flutter', 'Dart', 'REST API', 'JSON', 'Provider'],
      category: ProjectCategory.ecommerce,
      githubUrl: AppConstants.githubUrl,
      icon: FontAwesomeIcons.bagShopping,
      accentGradient: LinearGradient(
        colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
      ),
    ),

    // 6. CineVault
    const ProjectModel(
      id: 'cinevault',
      title: 'CineVault',
      subtitle: 'Movie & Media Explorer App',
      shortDescription:
          'Movie discovery application featuring live title search, category filtering, dark/light theme switching, and personalized favorites list.',
      problem:
          'Film enthusiasts need a responsive catalog app to explore trending titles, search actors, and save favorite movies offline.',
      solution:
          'Built CineVault with clean movie catalog screens, instant search queries, custom tab views, and local storage for user favorites.',
      architectureOverview:
          'Clean presentation layer with custom theming Cubit and Movie API repository handling.',
      keyFeatures: [
        'Search and category filtering functionality',
        'Dark & Light theme switching support',
        'Personalized local favorites list',
        'Category-based movie browsing',
      ],
      techStack: ['Flutter', 'Dart', 'Movie API', 'Theming Cubit', 'SharedPreferences'],
      category: ProjectCategory.mobile,
      githubUrl: AppConstants.githubUrl,
      icon: FontAwesomeIcons.film,
      accentGradient: LinearGradient(
        colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
      ),
    ),

    // 7. Readify
    const ProjectModel(
      id: 'readify',
      title: 'Readify',
      subtitle: 'Book Discovery & Preview App',
      shortDescription:
          'Feature-rich Flutter app for book lovers integrating an external API for book previewing, WebView preview screens, and Clean Architecture (MVVM + BLoC).',
      problem:
          'Allowing readers to search literary databases and preview sample book chapters directly within a native mobile wrapper.',
      solution:
          'Architected Readify using MVVM + BLoC pattern, integrating WebView for seamless embedded book previews and book search queries.',
      architectureOverview:
          'Clean Architecture (MVVM + BLoC) separating search logic, API client data, and WebView rendering.',
      keyFeatures: [
        'Clean Architecture (MVVM + BLoC)',
        'Integrated WebView for embedded book previews',
        'External Google Books API integration',
        'Seamless book search & favoriting experience',
      ],
      techStack: ['Flutter', 'Dart', 'MVVM', 'BLoC', 'WebView', 'REST API'],
      category: ProjectCategory.mobile,
      githubUrl: AppConstants.githubUrl,
      icon: FontAwesomeIcons.bookOpen,
      accentGradient: LinearGradient(
        colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
      ),
    ),

    // 8. GlobePulse
    const ProjectModel(
      id: 'globepulse',
      title: 'GlobePulse',
      subtitle: 'Real-Time Global News App',
      shortDescription:
          'Global news application delivering live headlines by category with search, multi-language switching, dark/light theming, and robust error handling.',
      problem:
          'Delivering fast news coverage without UI freezing during background article updates across multiple language locales.',
      solution:
          'Built GlobePulse connecting to live News APIs, featuring dynamic tab category navigation, search query filters, and instant Arabic/English language toggle.',
      architectureOverview:
          'Stateful Cubit architecture managing API error boundaries, fallback cached articles, and locale state.',
      keyFeatures: [
        'Live News API integration for top stories',
        'Custom search & category-based tab navigation',
        'Multi-language switching (English & Arabic)',
        'Responsive layout with robust error handling',
      ],
      techStack: ['Flutter', 'Dart', 'News API', 'Multi-Language', 'Theming'],
      category: ProjectCategory.mobile,
      githubUrl: AppConstants.githubUrl,
      icon: FontAwesomeIcons.newspaper,
      accentGradient: LinearGradient(
        colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
      ),
    ),
  ];
}
