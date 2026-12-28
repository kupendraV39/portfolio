import 'package:flutter/material.dart';
import '../models/nav_link.dart';
import '../models/service.dart';
import '../models/experience.dart';
import '../models/testimonial.dart';
import '../models/project.dart';

/// All portfolio data — mirrors src/constants/index.ts from the React project.
/// Update this file with your own experience, projects, and testimonials.

// ── Navigation ────────────────────────────────────────────────────────────────
const List<NavLink> navLinks = [
  NavLink(id: 'about', title: 'About'),
  NavLink(id: 'work', title: 'Work'),
  NavLink(id: 'contact', title: 'Contact'),
  NavLink(id: 'download', title: 'Download'),
];

// ── Services (About cards) ────────────────────────────────────────────────────
const List<Service> services = [
  Service(
    title: 'Cross-Platform Flutter (Mobile & Web)',
    icon: 'assets/images/mobile.png',
  ),
  Service(
    title: 'Java & Spring Boot Backends',
    icon: 'assets/images/backend.png',
  ),
  Service(
    title: 'Security & Session Architecture',
    icon: 'assets/images/web.png',
  ),
  Service(
    title: 'AI & LLM Integration (Spring AI)',
    icon: 'assets/images/creator.png',
  ),
];

// ── Technical Skills (Grouped by resume categories) ───────────────────────────
class SkillCategory {
  const SkillCategory({
    required this.title,
    required this.skills,
  });

  final String title;
  final List<String> skills;
}

const List<SkillCategory> skillCategories = [
  SkillCategory(
    title: 'Mobile & Web',
    skills: [
      'Flutter',
      'Dart',
      'flutter_bloc',
      'Provider',
      'GoRouter',
      'Flutter Web',
      'Responsive UI Development',
    ],
  ),
  SkillCategory(
    title: 'Backend',
    skills: [
      'Java (8/11/17)',
      'Spring Boot',
      'Spring MVC',
      'Spring AI',
      'REST APIs',
      'Hibernate',
      'JPA',
      'JDBC',
      'Ollama',
    ],
  ),
  SkillCategory(
    title: 'Databases',
    skills: [
      'MySQL',
      'PostgreSQL',
      'Firebase',
    ],
  ),
  SkillCategory(
    title: 'Architecture & Security',
    skills: [
      'Clean Architecture',
      'MVVM',
      'System Design (HLD/LLD)',
      'AES-GCM 256 Encryption',
      'PointyCastle',
    ],
  ),
  SkillCategory(
    title: 'Testing & Tools',
    skills: [
      'SonarQube',
      'bloc_test',
      'mocktail',
      'Git',
      'GitHub',
      'JIRA',
      'Postman',
      'Maven',
      'Agile/Scrum',
    ],
  ),
];

// ── Work Experience ───────────────────────────────────────────────────────────
final List<Experience> experiences = [
  const Experience(
    title: 'Associate Software Engineer (Flutter)',
    companyName: 'Exchek, Bengaluru',
    icon: 'assets/images/company/exchek.png',
    iconBg: Color(0xFF1D1836),
    date: 'June 2026 – Present',
    points: [
      'Building and maintaining the Customer Remittance Application and Partner Network Portal across Android, iOS, and Web using Flutter and BLoC.',
      'Implemented client-side AES-GCM 256 encryption (PointyCastle with dynamic IVs) for credential hashing and sensitive payment data transmission.',
      'Built proactive token refresh scheduling with mutex locks via Dio interceptors, a 10-minute inactivity watchdog, and a Web DOM visibility observer to prevent session drift in backgrounded browser tabs.',
      'Engineered a 3-tier Partner KYC onboarding pipeline with real-time NSDL PAN validation, bank account IFSC verification, document upload, and lifecycle state management (Approved, Input Required, Rejected).',
      'Optimized Flutter Web bundle size and rendering, and enforced SonarQube quality gates and bloc_test suites.',
    ],
  ),
  const Experience(
    title: 'Associate Software Engineer (Flutter)',
    companyName: 'DBQ Technologies Private Limited, Bengaluru',
    icon: 'assets/images/company/dbq.jpg',
    iconBg: Color(0xFF383E56),
    date: 'June 2025 – May 2026',
    points: [
      'Deployed as a client engineer on the Exchek cross-border fintech platform.',
      'Built a responsive component design system (typography, color tokens, and atomic widgets) that reduced code duplication across screens.',
      'Developed adaptive layouts for Mobile (<600px), Tablet (600–1023px), and Desktop (≥1024px) screen sizes.',
      'Integrated secure REST APIs for onboarding, KYC, and multi-currency transactions using flutter_bloc and repository patterns.',
      'Participated in Agile/Scrum sprints, daily stand-ups, and pull request reviews.',
    ],
  ),
  const Experience(
    title: 'Software Engineer Intern',
    companyName: 'TezHire AI, Bengaluru',
    icon: 'assets/images/company/tezhire.png',
    iconBg: Color(0xFFE6DEDD),
    date: 'Jan 2025 – May 2025',
    points: [
      'Developed RESTful backend services for candidate profiling using Java and Spring Boot with a layered Controller-Service-Repository architecture.',
      'Implemented relational database schemas and CRUD operations using Hibernate, JPA, and MySQL, with query optimization for frequent candidate searches.',
      'Added centralized exception handling (@RestControllerAdvice) and request validations to reduce unhandled server errors.',
      'Performed API debugging and regression testing using Postman.',
      'Worked in Agile/Scrum sprints with JIRA and Git/GitHub pull request workflows.',
    ],
  ),
];

// ── Education ─────────────────────────────────────────────────────────────────
class EducationItem {
  const EducationItem({
    required this.degree,
    required this.institution,
    required this.year,
  });

  final String degree;
  final String institution;
  final String year;
}

const List<EducationItem> educationList = [
  EducationItem(
    degree: 'B.Tech – Electronics & Communication Engineering',
    institution: 'Kuppam Engineering College, Andhra Pradesh',
    year: '2023',
  ),
];

// ── Testimonials ──────────────────────────────────────────────────────────────
const List<Testimonial> testimonials = [
  Testimonial(
    testimonial:
        "I thought it was impossible to make a website as beautiful as our product, but Rick proved me wrong.",
    name: 'Sara Lee',
    designation: 'CFO',
    company: 'Acme Co',
    image: 'https://randomuser.me/api/portraits/women/4.jpg',
  ),
  Testimonial(
    testimonial:
        "I've never met a web developer who truly cares about their clients' success like Rick does.",
    name: 'Chris Brown',
    designation: 'COO',
    company: 'DEF Corp',
    image: 'https://randomuser.me/api/portraits/men/5.jpg',
  ),
  Testimonial(
    testimonial:
        'After Rick optimized our website, our traffic increased by 50%. We can\'t thank them enough!',
    name: 'Lisa Wang',
    designation: 'CTO',
    company: '456 Enterprises',
    image: 'https://randomuser.me/api/portraits/women/6.jpg',
  ),
];

// ── Projects ──────────────────────────────────────────────────────────────────
const List<Project> projects = [
  Project(
    name: 'AI-Powered Chat Application',
    description:
        'Built an end-to-end multi-turn AI assistant integrating local open-source LLMs via Ollama and a Spring AI backend with token streaming. Features a responsive Flutter UI with real-time streaming, markdown rendering, syntax highlighting, conversation state caching, token rate limiting, PostgreSQL persistence, and prompt injection mitigation filters.',
    tags: [
      ProjectTag(name: 'flutter', colorType: 'blue'),
      ProjectTag(name: 'springboot', colorType: 'green'),
      ProjectTag(name: 'springai', colorType: 'pink'),
      ProjectTag(name: 'ollama', colorType: 'blue'),
      ProjectTag(name: 'postgresql', colorType: 'green'),
      ProjectTag(name: 'restapi', colorType: 'pink'),
    ],
    image: 'assets/images/carrent.png',
    sourceCodeLink: 'https://github.com/kupendraV39',
  ),
  Project(
    name: 'Learning Management System (LMS)',
    description:
        'Developed a Java & Spring Boot backend service with Role-Based Access Control (RBAC) for Admins, Instructors, and Students. Built course enrollment, progress tracking, and gradebook modules with transactional consistency to prevent concurrency conflicts.',
    tags: [
      ProjectTag(name: 'java', colorType: 'blue'),
      ProjectTag(name: 'springboot', colorType: 'green'),
      ProjectTag(name: 'springmvc', colorType: 'pink'),
      ProjectTag(name: 'mysql', colorType: 'blue'),
      ProjectTag(name: 'restapi', colorType: 'green'),
    ],
    image: 'assets/images/jobit.png',
    sourceCodeLink: 'https://github.com/kupendraV39',
  ),
];
