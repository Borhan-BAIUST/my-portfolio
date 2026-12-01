// All portfolio content lives here. Edit this file to update the site.

class LinkRef {
  const LinkRef(this.label, this.url);
  final String label;
  final String url;
}

class Project {
  const Project({
    required this.no,
    required this.name,
    required this.domain,
    required this.status,
    required this.summary,
    required this.stack,
    required this.built,
    this.metric,
    this.links = const [],
  });

  final String no;
  final String name;
  final String domain;
  final String status; // Live · Web · In testing · Built
  final String summary;
  final List<String> stack;
  final List<String> built;
  final String? metric;
  final List<LinkRef> links;
}

class Role {
  const Role({
    required this.period,
    required this.title,
    required this.org,
    this.points = const [],
  });

  final String period;
  final String title;
  final String org;
  final List<String> points;
}

class SkillGroup {
  const SkillGroup(this.label, this.items);
  final String label;
  final List<String> items;
}

// ── Contact ──────────────────────────────────────────────────────────────
const email = 'borhanuddin3298@gmail.com';
const phoneLabel = '+880 1846-998269';
const phoneUrl = 'tel:+8801846998269';
const githubUrl = 'https://github.com/Borhan-BAIUST';
const linkedinUrl = 'https://www.linkedin.com/in/mdborhan/';
const pubDevUrl = 'https://pub.dev/packages/flutter_zoom_image';
// Flutter Web serves bundled assets under assets/<asset path>.
const cvUrl = 'assets/assets/MD_Borhan_Uddin_Flutter_Developer_Resume.pdf';

const navItems = [
  'Work',
  'Experience',
  'Education',
  'Toolkit',
  'Open source',
  'Contact',
];

const introBody =
    'Over 3.5 years at DevxHub and Webbysys I have owned apps end to end — '
    'architecture, state management, payments, maps, notifications and store '
    'release — across ed-tech, on-demand services, ride-sharing, e-commerce '
    'and healthcare.';

const facts = [
  ('3.5+', 'Years in Flutter'),
  ('07', 'Apps live in stores'),
  ('10K+', 'Downloads on one app'),
  ('150', 'Pub points, own package'),
];

// ── Work ────────────────────────────────────────────────────────────────
const projects = <Project>[
  Project(
    no: '01',
    name: 'SKMobile School',
    domain: 'Ed-tech',
    status: 'Live',
    summary:
        'A learning platform where students buy engineering courses, stream '
        'lessons and download them to study offline.',
    metric: '5K+ downloads · 1,000+ students',
    stack: ['BLoC', 'Stripe', 'Firebase', 'REST APIs', 'Clean Architecture'],
    built: [
      'Set up and maintained Clean Architecture with BLoC across the app, with unit and widget tests for BLoC logic and core screens.',
      'Authentication with reCAPTCHA protection, user profiles and Firebase push notifications.',
      'Video player with offline download and offline playback for students on weak connections.',
      'Stripe checkout for course purchases, plus screenshot prevention to protect paid content.',
    ],
    links: [
      LinkRef('Play Store',
          'https://play.google.com/store/apps/details?id=com.devxhub.skmobileschool'),
      LinkRef('App Store', 'https://apps.apple.com/app/id6475169754'),
    ],
  ),
  Project(
    no: '02',
    name: 'Muslim Times Pro',
    domain: 'Lifestyle',
    status: 'Live',
    summary:
        'An Islamic daily-practice app for prayer, Quran reading and worship '
        'tracking, tuned to each user\'s mosque and time zone.',
    metric: '10K+ downloads',
    stack: [
      'BLoC',
      'Firebase',
      'Geolocator',
      'Local notifications',
      'Home widgets'
    ],
    built: [
      'Time-zone-aware prayer times with mosque-specific setup and configurable Iqamah times.',
      'Adhan and reminder alerts using both Firebase push and scheduled local notifications.',
      'Home-screen app widgets, a Qibla compass and a nearby mosque finder.',
      'Quran & Hadith reader, Zikir and Amol counters with saved progress, and in-app donations.',
      'Multi-language localization and customizable themes.',
    ],
    links: [
      LinkRef('Play Store',
          'https://play.google.com/store/apps/details?id=com.devxhub.muslimtimespro'),
      LinkRef('App Store', 'https://apps.apple.com/app/id6740039144'),
    ],
  ),
  Project(
    no: '03',
    name: 'FareNow',
    domain: 'On-demand services',
    status: 'Live',
    summary:
        'Two connected apps: customers book home repairs, cleaning, rides and '
        'deliveries; providers manage jobs, routes and earnings.',
    stack: ['GetX', 'Stripe', 'Flutterwave', 'Google Maps', 'Geocoding'],
    built: [
      'Authentication, provider profiles with ratings and upfront pricing, and the booking flow.',
      'Stripe and Flutterwave payment gateways for in-app payment after job completion.',
      'Real-time provider tracking on Google Maps, with geocoding for address search and pickup.',
      'Provider job alerts, work hours and service radius, GPS navigation, and an earnings dashboard with bank cashout.',
    ],
    links: [
      LinkRef('User app · Play Store',
          'https://play.google.com/store/apps/details?id=com.app.farenow'),
      LinkRef(
          'User app · App Store', 'https://apps.apple.com/app/id1638701755'),
      LinkRef('Provider app · Play Store',
          'https://play.google.com/store/apps/details?id=com.farenow.provider'),
      LinkRef('Provider app · App Store',
          'https://apps.apple.com/app/id1638701698'),
    ],
  ),
  Project(
    no: '04',
    name: 'Ride-Share',
    domain: 'Mobility',
    status: 'Live',
    summary: 'Peer-to-peer ride sharing where drivers offer seats in their own '
        'cars and passengers request rides nearby.',
    stack: [
      'Riverpod',
      'Google Maps SDK',
      'Firebase Realtime DB',
      'Geolocator'
    ],
    built: [
      'Live driver and passenger location tracking on Google Maps with Firebase Realtime Database.',
      'Ride request and acceptance flow, in-app chat, trip history, and driver and passenger profiles.',
    ],
  ),
  Project(
    no: '05',
    name: 'Proofsell',
    domain: 'E-commerce',
    status: 'Live',
    summary:
        'A two-sided marketplace: a shopping app for customers and a companion '
        'app for vendors to run inventory and orders.',
    stack: ['Riverpod', 'Stripe', 'Flutterwave', 'REST APIs'],
    built: [
      'Customer app: product listings, cart, checkout with Stripe and Flutterwave, and order tracking, with unit tests for cart and checkout logic.',
      'Vendor app: inventory management, merchant dashboard and real-time order fulfilment updates.',
    ],
    links: [
      LinkRef('Play Store',
          'https://play.google.com/store/apps/details?id=com.proofsell.customer'),
      LinkRef('App Store', 'https://apps.apple.com/app/id6755882846'),
    ],
  ),
  Project(
    no: '06',
    name: 'MyHealthMatch',
    domain: 'Healthcare',
    status: 'Web',
    summary:
        'A Flutter Web platform that matches patients with the right doctors '
        'and handles booking and messaging in the browser.',
    stack: ['Flutter Web', 'GetX', 'Firebase', 'Google Maps'],
    built: [
      'Authentication and AI-based doctor-patient matching, with appointment booking and provider profile verification.',
      'Google Maps with custom markers pinpointing doctor and clinic locations.',
      'Fully responsive layout for desktop, tablet and mobile browsers, with secure patient-doctor messaging.',
      'Complex state across multiple services and multi-step flows, managed with GetX.',
    ],
    links: [LinkRef('myhealthmatch.ai', 'https://myhealthmatch.ai/')],
  ),
  Project(
    no: '07',
    name: 'Notivio',
    domain: 'Productivity',
    status: 'Live',
    summary: 'A notes, reminders and task planner with custom alert categories '
        'and flexible scheduling.',
    stack: ['BLoC', 'Firebase Cloud Messaging'],
    built: [
      'Custom alert categories, scheduling, notification history and user preferences, with push delivery through FCM.',
    ],
    links: [
      LinkRef('Play Store',
          'https://play.google.com/store/apps/details?id=com.devxhub.notivio'),
      LinkRef('App Store', 'https://apps.apple.com/app/id6748751923'),
    ],
  ),
  Project(
    no: '08',
    name: '247eSIM',
    domain: 'Telecom',
    status: 'In testing',
    summary: 'Buy, activate and manage eSIM data plans for travel in many '
        'countries, with no physical SIM.',
    stack: ['GetX', 'Firebase Auth', 'Carrier eSIM APIs'],
    built: [
      'Multi-country eSIM catalogue with purchase and instant activation through carrier APIs.',
      'Active plan management and top-up.',
    ],
  ),
  Project(
    no: '09',
    name: 'Skate App',
    domain: 'Community',
    status: 'On hold',
    summary: 'A community app for skaters to log sessions, find spots and '
        'connect. Released to Play Store internal testing and TestFlight '
        'before the project was put on hold.',
    stack: ['BLoC', 'Firestore', 'Google Maps SDK'],
    built: [
      'Session logging, skate-spot discovery on Google Maps, a community feed and social sharing.',
    ],
  ),
  Project(
    no: '10',
    name: 'POM (Peace of Mind)',
    domain: 'Planning',
    status: 'In testing',
    summary: 'A planning app that lets users organize their funeral and '
        'end-of-life arrangements.',
    stack: ['GetX'],
    built: [
      'Planning flows for funeral and end-of-life arrangements, built with GetX; in pre-release testing.',
    ],
  ),
];

// ── Experience ──────────────────────────────────────────────────────────
const roles = <Role>[
  Role(
    period: 'Jun 2023 — Present',
    title: 'Flutter Developer',
    org: 'DevxHub Ltd.',
    points: [
      'Owned end-to-end development of 7 production apps on Google Play and the App Store, from architecture to store release and maintenance.',
      'Worked across BLoC, Riverpod and GetX codebases built on Clean Architecture.',
      'Integrated Stripe, Flutterwave, Google Maps, Firebase and FCM across ed-tech, services, mobility, e-commerce and healthcare products.',
      'Published flutter_zoom_image to pub.dev under the company\'s verified publisher.',
    ],
  ),
  Role(
    period: 'Sep 2022 — May 2023',
    title: 'Junior Flutter Developer',
    org: 'Webbysys',
    points: [
      'Built a student data collection app adopted by 3 schools to onboard 1,000+ students digitally.',
      'Built the student and teacher portal UI for an eSchool platform and synced data through REST APIs.',
      'Built reusable UI modules for a hospital management system: appointments, billing and patient records.',
    ],
  ),
  Role(
    period: 'May 2022 — Aug 2022',
    title: 'Mobile App Development Intern',
    org: 'Bakhrabad Gas Distribution Co. Ltd.',
    points: [
      'Prototyped a billing information app to cut time spent on manual billing queries.',
      'Mapped and visualized active gas network connections for field maintenance teams.',
      'Gathered requirements from several departments so the tools matched real workflows.',
    ],
  ),
];

// ── Education ───────────────────────────────────────────────────────────
const education = <Role>[
  Role(
    period: '2018 — 2022',
    title: 'B.Sc. in Computer Science & Engineering',
    org:
        'Bangladesh Army International University of Science & Technology (BAIUST)',
  ),
];

// ── Toolkit ─────────────────────────────────────────────────────────────
const toolkit = <SkillGroup>[
  SkillGroup('Mobile & Web', [
    'Flutter, Dart, Flutter Web',
    'Responsive & adaptive UI',
    'Custom animations',
    'Home-screen widgets',
    'Platform channels, deep linking',
    'Localization (intl), theming',
  ]),
  SkillGroup('State & Architecture', [
    'BLoC / Cubit, Riverpod',
    'GetX, Provider',
    'Clean Architecture, MVVM',
    'Repository pattern, SOLID',
    'get_it, injectable',
  ]),
  SkillGroup('Data & Backend', [
    'Firebase: Auth, Firestore, Realtime DB',
    'Storage, FCM, Remote Config',
    'Supabase, MySQL',
    'REST APIs, Dio (interceptors, token refresh)',
    'WebSockets',
    'Hive, sqflite, secure storage',
  ]),
  SkillGroup('Maps & Payments', [
    'Google Maps SDK',
    'Geolocator, geocoding',
    'Stripe',
    'Flutterwave',
  ]),
  SkillGroup('Testing & Release', [
    'Unit, widget, integration tests',
    'mocktail, bloc_test',
    'DevTools performance profiling',
    'GitHub Actions, Codemagic, Fastlane',
    'Build flavors, Firebase App Distribution',
    'Play Console, App Store Connect',
    'Crashlytics, Analytics',
  ]),
  SkillGroup('Tools & Process', [
    'Git, GitHub, GitLab',
    'GoRouter, freezed, json_serializable',
    'Jira, Figma, Postman',
    'Agile / Scrum',
    'AI-assisted development: Copilot, Cursor, Claude',
  ]),
];

// ── Open source ─────────────────────────────────────────────────────────
const packageFacts = [
  ('Widgets', 'ZoomImage, TileZoom'),
  ('Platforms', 'Android, iOS, Web, macOS, Windows, Linux'),
  ('Dependencies', 'Flutter SDK only'),
  ('Pub points', '150'),
  ('Publisher', 'devxhub.com (verified)'),
];

const packageSnippet = '''# pubspec.yaml
dependencies:
  flutter_zoom_image: ^1.0.1

// main.dart
import 'package:flutter_zoom_image/flutter_zoom_image.dart';''';
