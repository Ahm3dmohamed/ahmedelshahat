import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  bool get isArabic => locale.languageCode == 'ar';

  String get(String key) {
    if (isArabic) {
      return _ar[key] ?? _en[key] ?? key;
    }
    return _en[key] ?? key;
  }

  static const Map<String, String> _en = {
    // Navigation
    'nav_home': 'Home',
    'nav_about': 'About',
    'nav_experience': 'Experience',
    'nav_projects': 'Projects',
    'nav_skills': 'Skills',
    'nav_engineering': 'How I Build',
    'nav_education': 'Education',
    'nav_contact': 'Contact',
    'nav_talk': "Let's Talk",

    // Hero Section
    'hero_badge': 'Flutter Developer',
    'hero_title_1': 'Building Scalable',
    'hero_title_2': 'Digital Products with Flutter.',
    'hero_subtitle':
        'Flutter developer focused on clean architecture, scalable state management (BLoC/Cubit), responsive interfaces, REST APIs, Firebase, and modern cross-platform mobile experiences.',
    'cta_view_work': 'View My Work',
    'cta_contact': "Let's Work Together",
    'cta_download_cv': 'Download CV',

    // Trust Strip
    'trust_clean_arch': 'Clean Architecture',
    'trust_bloc': 'BLoC / Cubit',
    'trust_firebase': 'Firebase Services',
    'trust_rest_api': 'RESTful APIs',
    'trust_responsive': 'Responsive UI/UX',
    'trust_ai': 'AI Integration',
    'trust_payments': 'Stripe & PayPal',

    // About Section
    'about_tag': '01. ABOUT ME',
    'about_title': 'Engineering Scalable, High-Performance Mobile Applications',
    'about_intro_1':
        'I am a dedicated Flutter Developer with a strong foundation in software engineering, Clean Architecture, and maintainable state management.',
    'about_intro_2':
        'Proficient in building cross-platform applications with seamless user interfaces, real-time backend API integrations, and robust offline capabilities. Focused on writing clean, readable code and delivering production-ready mobile systems.',
    'principle_1_title': 'Clean Architecture',
    'principle_1_desc':
        'Decoupled presentation, domain, and data layers for maintainable and testable codebases.',
    'principle_2_title': 'Scalable State Management',
    'principle_2_desc':
        'Predictable reactive state flow using BLoC and Cubit to manage complex application states efficiently.',
    'principle_3_title': 'Responsive & Adaptive UI',
    'principle_3_desc':
        'Flawless UI execution across desktop, tablet, and mobile with pixel-perfect widget scaling.',
    'principle_4_title': 'API & Backend Integration',
    'principle_4_desc':
        'Seamless communication with RESTful web APIs, Firebase Cloud Firestore, Auth, and Push Notifications.',

    // Experience Section
    'exp_tag': '02. PROFESSIONAL EXPERIENCE',
    'exp_title': 'Practical Industry Internships & Contributions',
    'exp_cs_academy_title': 'Flutter Developer Intern',
    'exp_cs_academy_org': 'CS Academy',
    'exp_cs_academy_period': 'Internship',
    'exp_cs_academy_desc_1': 'Built responsive Flutter UIs adhering to Clean Architecture and BLoC state management.',
    'exp_cs_academy_desc_2': 'Integrated RESTful APIs, JSON data parsing, and Firebase backend services.',
    'exp_route_title': 'Flutter Developer Intern',
    'exp_route_org': 'Route Academy',
    'exp_route_period': 'Internship',
    'exp_route_desc_1': 'Applied enterprise best practices in state management and modular application structure.',
    'exp_route_desc_2': 'Recognized by the senior instructor for outstanding technical performance and project execution.',

    // Projects Section
    'proj_tag': '03. FEATURED WORK',
    'proj_title': 'Real-World Products & Mobile Solutions',
    'filter_all': 'All Projects',
    'filter_featured': 'Featured',
    'filter_mobile': 'Mobile Apps',
    'filter_ecommerce': 'E-Commerce',
    'filter_healthcare': 'Healthcare & AI',

    'flagship_badge': 'FLAGSHIP PROJECT (GRADUATION)',
    'aoun_title': 'Aoun (عون)',
    'aoun_subtitle': 'Intelligent AI-Powered Donation & Healthcare Platform',
    'aoun_desc':
        'An AI-driven donation and humanitarian assistance platform built with Flutter and Clean Architecture. Utilizes Groq Llama 3.3 AI models to recommend verified cases, analyze health symptoms, locate nearby medical centers with Google Maps & OpenStreetMap, and streamline donor giving.',
    
    'doc_title': 'DoctorHub App',
    'doc_subtitle': 'Modern Healthcare & Doctor Appointment Mobile System',
    'doc_desc':
        'Feature-rich healthcare application allowing users to discover specialists, schedule appointments, search specialities, chat with doctors, and manage personal medical records.',

    'fresh_title': 'FreshCart',
    'fresh_subtitle': 'Real-Time Grocery Market E-Commerce Solution',
    'fresh_desc':
        'Freelance grocery shopping platform with real-time Firebase Authentication, BLoC state management, dynamic product filtering, cart management, and smooth navigation UI.',

    'flora_title': 'FloraMart',
    'flora_subtitle': 'Offline Flower Store Shopping Interface',
    'flora_desc':
        'High-performance offline Flutter shopping experience featuring local JSON data parsing, grid-based layout, cart logic, and lightweight responsive interactions.',

    'shopsphere_title': 'ShopSphere',
    'shopsphere_desc': 'Complete mobile shopping experience supporting product browsing, cart management, checkout UX, and REST API integration.',

    'cinevault_title': 'CineVault',
    'cinevault_desc': 'Movie explorer app with live search, category filtering, dark/light theming support, and personalized favorites list.',

    'readify_title': 'Readify',
    'readify_desc': 'Feature-rich book discovery application built with Clean Architecture (MVVM + BLoC), WebView previews, and external book API.',

    'globepulse_title': 'GlobePulse',
    'globepulse_desc': 'Real-time global news app delivering live headlines by category with search, multi-language switching, and robust error handling.',

    'btn_case_study': 'View Case Study',
    'btn_github': 'GitHub Repo',
    'btn_live_demo': 'Live Preview',

    // Modal Case Study Keys
    'modal_overview': 'Project Overview',
    'modal_problem': 'Problem & Opportunity',
    'modal_solution': 'Engineering Solution',
    'modal_architecture': 'Architecture & Technical Decisions',
    'modal_features': 'Key Features',
    'modal_tech_stack': 'Technologies & Libraries',

    // Skills Section
    'skills_tag': '04. TECHNICAL STACK',
    'skills_title': 'Enterprise Technology Ecosystem',
    'cat_languages': 'Languages & Core',
    'cat_architecture': 'Architecture & State',
    'cat_ui': 'UI/UX & Design Systems',
    'cat_backend': 'Backend & Cloud APIs',
    'cat_payments': 'Payments & Integrations',
    'cat_tools': 'Tools & Workflows',

    // Engineering Workflow Section
    'eng_tag': '05. ENGINEERING PHILOSOPHY',
    'eng_title': 'How I Build Scalable Software',
    'step_1': 'Understand',
    'step_1_desc': 'Analyze domain requirements, target users, and technical constraints.',
    'step_2': 'Architect',
    'step_2_desc': 'Structure feature-first Clean Architecture with clear layer separation.',
    'step_3': 'Design',
    'step_3_desc': 'Craft responsive design tokens, spacing scale, and theme system.',
    'step_4': 'Develop',
    'step_4_desc': 'Implement UI widgets, BLoC state cubits, and immutable models.',
    'step_5': 'Integrate',
    'step_5_desc': 'Connect RESTful APIs, Dio/Retrofit clients, Firebase services.',
    'step_6': 'Test',
    'step_6_desc': 'Verify state edge cases, error boundaries, and null safety.',
    'step_7': 'Optimize',
    'step_7_desc': 'Eliminate unnecessary rebuilds with const widgets and lazy loading.',
    'step_8': 'Ship',
    'step_8_desc': 'Deploy production build with clean CI/CD branching and versioning.',

    'arch_diagram_title': 'Clean Architecture Flow',
    'arch_presentation': 'Presentation Layer\n(UI Widgets & Screens)',
    'arch_bloc': 'State Management\n(BLoC / Cubit logic)',
    'arch_domain': 'Domain Layer\n(Use Cases & Entities)',
    'arch_repo': 'Repository Contracts\n(Abstractions)',
    'arch_data': 'Data Layer\n(Data Sources & DTOs)',
    'arch_external': 'External Services\n(REST APIs / Firebase)',

    // Education Section
    'edu_tag': '06. ACADEMIC BACKGROUND',
    'edu_title': 'Computer Science Degree & Foundations',
    'edu_degree': 'Bachelor of Computer Science',
    'edu_inst': 'Higher Technological Institute (HTI)',
    'edu_grade': 'Grade: 3.22 / 4.0',
    'edu_coursework': 'Key Coursework: Data Structures, Object-Oriented Programming (OOP), Software Engineering, Mobile Application Development.',

    // Contact Section
    'contact_tag': '07. GET IN TOUCH',
    'contact_title': 'Have a Product or Project in Mind?',
    'contact_subtitle': "Let's turn your idea into a polished, high-performance Flutter mobile application.",
    'form_name': 'Your Name',
    'form_name_hint': 'e.g. John Smith',
    'form_email': 'Your Email Address',
    'form_email_hint': 'e.g. john@company.com',
    'form_message': 'Your Message',
    'form_message_hint': 'Describe your project or role opportunities...',
    'form_send': 'Send Message',
    'form_sending': 'Sending...',
    'form_success': 'Message Sent Successfully! I will reply to you shortly.',
    'err_required': 'This field is required',
    'err_email': 'Please enter a valid email address',
    'err_short': 'Message must be at least 10 characters',

    // Footer
    'footer_copy': '© 2026 Ahmed Mohamed El Shahat. Built with Flutter Web & Clean Architecture.',
  };

  static const Map<String, String> _ar = {
    // Navigation
    'nav_home': 'الرئيسية',
    'nav_about': 'عن المهندس',
    'nav_experience': 'الخبرات',
    'nav_projects': 'المشاريع',
    'nav_skills': 'المهارات',
    'nav_engineering': 'كيف أبني التطبيقات',
    'nav_education': 'التعليم',
    'nav_contact': 'تواصل معي',
    'nav_talk': 'تحدث معي',

    // Hero Section
    'hero_badge': 'مطور تطبيقات فلاتر (Flutter)',
    'hero_title_1': 'بناء منتجات رقمية',
    'hero_title_2': 'قابلة للتوسع باستخدام Flutter',
    'hero_subtitle':
        'مطور فلاتر متخصص في المعمارية النظيفة (Clean Architecture)، إدارة الحالة البرمجية المتقدمة (BLoC/Cubit)، الواجهات التفاعلية، الربط مع خدمات REST APIs وفيربيز (Firebase)، وبناء تطبيقات موبايل احترافية.',
    'cta_view_work': 'عرض أعمالي',
    'cta_contact': 'دعنا نعمل معاً',
    'cta_download_cv': 'تحميل السيرة الذاتية',

    // Trust Strip
    'trust_clean_arch': 'معمارية كClean Architecture',
    'trust_bloc': 'إدارة الحالة BLoC / Cubit',
    'trust_firebase': 'خدمات فيربيز Firebase',
    'trust_rest_api': 'واجهات برمجة REST APIs',
    'trust_responsive': 'واجهات متجاوبة الشاشات',
    'trust_ai': 'دمج الذكاء الاصطناعي',
    'trust_payments': 'بوابات الدفع الإلكتروني',

    // About Section
    'about_tag': '01. نبذة عني',
    'about_title': 'هندسة تطبيقات موبايل عالية الأداء وقابلة للتوسع',
    'about_intro_1':
        'أنا أحمد محمد الشحات، مطور فلاتر شغوف بتطبيق أفضل الممارسات الهندسيّة، المعمارية النظيفة، وإدارة الكود البرمجي القابل للصيانة والتعامل مع المشاريع المعقدة.',
    'about_intro_2':
        'متمكن من تطوير تطبيقات متعددة المنصات بواجهات سلسة، ربط البيانات المباشرة مع الخوادم، وإدارة التخزين المحلي. أركز على كتابة كود برمجى نظيف ومستقر جاهز للإنتاج.',
    'principle_1_title': 'المعمارية النظيفة (Clean Architecture)',
    'principle_1_desc':
        'فصل طبقات العرض والمنطق والبيانات لضمان سهولة الصيانة والاختبار المستقبلي.',
    'principle_2_title': 'إدارة الحالة القابلة للتوسع',
    'principle_2_desc':
        'التحكم المتوقع في حالة التطبيق باستخدام BLoC و Cubit لمعالجة البيانات المعقدة بكفاءة عالية.',
    'principle_3_title': 'واجهات متجاوبة ومتكيفة',
    'principle_3_desc':
        'تنفيذ واجهات مستخدم متناسقة بدقة على أجهزة الحاسوب، اللوحية، والهواتف الذكية.',
    'principle_4_title': 'ربط الخوادم والـ APIs',
    'principle_4_desc':
        'الاتصال السلس مع واجهات برمجة التطبيقات REST APIs وخدمات Firebase المختلفة.',

    // Experience Section
    'exp_tag': '02. الخبرة المهنية',
    'exp_title': 'التدريب العملي والمسيرة المهنية',
    'exp_cs_academy_title': 'متدرب تطوير تطبيقات فلاتر',
    'exp_cs_academy_org': 'أكاديمية CS Academy',
    'exp_cs_academy_period': 'فترة تدريبية',
    'exp_cs_academy_desc_1': 'بناء واجهات فلاتر متجاوبة باستخدام Clean Architecture وإدارة الحالة BLoC.',
    'exp_cs_academy_desc_2': 'ربط واجهات البرمجة RESTful APIs وتحليل بيانات JSON وخدمات Firebase.',
    'exp_route_title': 'متدرب تطوير تطبيقات فلاتر',
    'exp_route_org': 'أكاديمية Route Academy',
    'exp_route_period': 'فترة تدريبية',
    'exp_route_desc_1': 'تطبيق أفضل الممارسات في هيكلة التطبيقات وإدارة الحالة.',
    'exp_route_desc_2': 'تم التكريم والتقدير من قبل المحاضر للأداء المتميز في المشاريع.',

    // Projects Section
    'proj_tag': '03. معرض المشاريع',
    'proj_title': 'منتجات حقيقية وحلول برمجية متكاملة',
    'filter_all': 'جميع المشاريع',
    'filter_featured': 'المميزة',
    'filter_mobile': 'تطبيقات الموبايل',
    'filter_ecommerce': 'المتاجر الإلكترونية',
    'filter_healthcare': 'الرعاية الصحية والذكاء الاصطناعي',

    'flagship_badge': 'مشروع التخرج الرئيسي',
    'aoun_title': 'مشروع عون (Aoun)',
    'aoun_subtitle': 'منصة التبرعات والخدمات الطبية المدعومة بالذكاء الاصطناعي',
    'aoun_desc':
        'منصة تبرعات إنسانية وطبية متكاملة تم بناؤها باستخدام Flutter و Clean Architecture. تعتمد على نماذج الذكاء الاصطناعي Groq Llama 3.3 لتحديد الحالات المستحقة، تحليل الأعراض الطبية، وتحديد أقرب المراكز الطبية عبر خراط خرائط Google و OpenStreetMap.',

    'doc_title': 'تطبيق DoctorHub',
    'doc_subtitle': 'منظومة حجز واستشارات الأطباء الطبية',
    'doc_desc':
        'تطبيق طبي متكامل يتيح للمستخدمين استكشاف الأطباء، حجز المواعيد، البحث حسب التخصص، المحادثة المباشرة مع الأطباء، وإدارة السجلات الطبية الشخصية.',

    'fresh_title': 'FreshCart',
    'fresh_subtitle': 'تطبيق متجر الخضروات والفواكه المباشر',
    'fresh_desc':
        'مشروع حُر (Freelance) لتسوق المنتجات الغذائية مع مصادقة Firebase الحية، إدارة حالة BLoC، تصفية المنتجات، وسلة التسوق.',

    'flora_title': 'FloraMart',
    'flora_subtitle': 'تطبيق متجر الزهور الشغال بدون إنترنت',
    'flora_desc':
        'تطبيق تسوق زهور عالي الأداء مع معالجة بيانات JSON المحلية، تصميم شبكي أنيق، ومنطق سلة التسوق السريع.',

    'shopsphere_title': 'ShopSphere',
    'shopsphere_desc': 'تجربة تسوق موبايل كاملة تدعم تصفح المنتجات، إدارة السلة، إتمام الشراء، وربط REST APIs.',

    'cinevault_title': 'CineVault',
    'cinevault_desc': 'تطبيق استكشاف الأفلام والتقييمات مع البحث المباشر، التصفية، ودعم الوضع الداكن والفيوريت.',

    'readify_title': 'Readify',
    'readify_desc': 'تطبيق استكشاف الكتب والمراجعات مبني باستخدام Clean Architecture (MVVM + BLoC) وعرض WebView.',

    'globepulse_title': 'GlobePulse',
    'globepulse_desc': 'تطبيق الأخبار العالمية المباشرة يقدم أحدث الأخبار حسب الفئات مع دعم متعدد اللغات والبحث.',

    'btn_case_study': 'عرض دراسة الحالة',
    'btn_github': 'مستودع GitHub',
    'btn_live_demo': 'معاينة حية',

    // Modal Case Study Keys
    'modal_overview': 'نظرة عامة على المشروع',
    'modal_problem': 'المشكلة والفرصة',
    'modal_solution': 'الحل الهندسي',
    'modal_architecture': 'المعمارية والقرارات التقنية',
    'modal_features': 'المميزات الرئيسية',
    'modal_tech_stack': 'التقنيات والمكتبات',

    // Skills Section
    'skills_tag': '04. المهارات التقنية',
    'skills_title': 'المنظومة التقنية الهندسية',
    'cat_languages': 'اللغات والأساسيات',
    'cat_architecture': 'المعمارية وإدارة الحالة',
    'cat_ui': 'الواجهات وأنظمة التصميم',
    'cat_backend': 'الخوادم والـ APIs',
    'cat_payments': 'الدفع الإلكتروني والربط',
    'cat_tools': 'أدوات العمل والتحكم',

    // Engineering Workflow Section
    'eng_tag': '05. الفلسفة الهندسية',
    'eng_title': 'كيف أبني البرمجيات',
    'step_1': 'الفهم والتحليل',
    'step_1_desc': 'تحليل متطلبات المجال والمستخدمين والقيود التقنية.',
    'step_2': 'التصميم المعماري',
    'step_2_desc': 'هيكلة Clean Architecture مع فصل تام للطبقات.',
    'step_3': 'نظام التصميم',
    'step_3_desc': 'إعداد الألوان والخطوط والأبعاد المتجاوبة.',
    'step_4': 'التطوير',
    'step_4_desc': 'كتابة عناصر الواجهة وحالات BLoC ونماذج البيانات.',
    'step_5': 'الربط والتكامل',
    'step_5_desc': 'ربط خدمات REST APIs و Firebase وعملاء Dio.',
    'step_6': 'الاختبار',
    'step_6_desc': 'التحقق من الحالات الاستثنائية وتفادي أخطاء Null Safety.',
    'step_7': 'تحسين الأداء',
    'step_7_desc': 'منع إعادة البناء غير الضرورية باستخدام const widgets.',
    'step_8': 'النشر والرفع',
    'step_8_desc': 'نشر النسخة النهائية مع التحكم في فروع Git.',

    'arch_diagram_title': 'مخطط Clean Architecture',
    'arch_presentation': 'طبقة العرض والواجهات\n(UI Widgets & Screens)',
    'arch_bloc': 'إدارة الحالة البرمجية\n(BLoC / Cubit logic)',
    'arch_domain': 'طبقة قواعد العمل\n(Use Cases & Entities)',
    'arch_repo': 'عقود المستودعات\n(Repository Contracts)',
    'arch_data': 'طبقة جلب البيانات\n(Data Sources & DTOs)',
    'arch_external': 'الخدمات الخارجية\n(REST APIs / Firebase)',

    // Education Section
    'edu_tag': '06. المؤهل الأكاديمي',
    'edu_title': 'التعليم الأكاديمي وعلوم الحاسب',
    'edu_degree': 'بكالوريوس علوم الحاسب',
    'edu_inst': 'المعهد العالي التكنولوجي (HTI)',
    'edu_grade': 'المعدل التراكمي: 3.22 / 4.0',
    'edu_coursework': 'المواد الدراسية: هياكل البيانات، البرمجة كائنية التوجه (OOP)، هندسة البرمجيات، تطوير تطبيقات الموبايل.',

    // Contact Section
    'contact_tag': '07. تواصل معي',
    'contact_title': 'هل لديك مشروع أو تطبيق ترغب في بنائه؟',
    'contact_subtitle': 'دعنا نحول فكرتك إلى تطبيق فلاتر احترافي عالي الأداء.',
    'form_name': 'الاسم الكريم',
    'form_name_hint': 'مثال: أحمد محمد',
    'form_email': 'البريد الإلكتروني',
    'form_email_hint': 'مثال: ahmed@company.com',
    'form_message': 'رسالتك',
    'form_message_hint': 'اكتب تفاصيل المشروع أو الفرصة المتاحة...',
    'form_send': 'إرسال الرسالة',
    'form_sending': 'جاري الإرسال...',
    'form_success': 'تم إرسال رسالتك بنجاح! سأرد عليك في أقرب وقت.',
    'err_required': 'هذا الحقل مطلوب',
    'err_email': 'يرجى إدخال بريد إلكتروني صحيح',
    'err_short': 'الرسالة يجب أن لا تقل عن 10 أحرف',

    // Footer
    'footer_copy': '© 2026 أحمد محمد الشحات. تم البناء باستخدام Flutter Web و Clean Architecture.',
  };
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
