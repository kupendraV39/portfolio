/// Mirrors constants/config.ts from the React project.
/// Edit this file to personalise the portfolio.
class AppConfig {
  AppConfig._();

  // ── Personal info ─────────────────────────────────────────────
  static const String title = 'Kupendra V | Portfolio';
  static const String fullName = 'Kupendra V';
  static const String email = 'kupendrav34@gmail.com';
  static const String phone = '+91 7095565827';
  static const String location = 'Bengaluru, India';
  static const String githubUrl = 'https://github.com/kupendraV39';
  static const String portfolioUrl = 'https://kupendra-portfolio.web.app';

  // ── Hero ─────────────────────────────────────────────────────
  static const String heroName = 'Kupendra';
  static const List<String> heroSubtitle = [
    'Associate Software Engineer',
    'Flutter | Dart | Java | Spring Boot | Spring AI',
    'Cross-platform fintech apps & backend services',
  ];

  // ── Section headers ───────────────────────────────────────────
  static const String aboutSub = 'Introduction';
  static const String aboutHead = 'Overview.';
  static const String aboutBody =
      "Associate Software Engineer with 2.2 years hands-on experience building "
      "cross-platform fintech applications in Flutter (Android, iOS, Web) and "
      "backend services using Java and Spring Boot. Currently at Exchek, "
      "working on the Customer Remittance Application and Partner Network "
      "Portal. Experienced in Clean Architecture, BLoC state management, "
      "client-side AES-GCM 256 encryption, token and session management, and "
      "SonarQube quality gates.";

  static const String experienceSub = 'What I have done so far';
  static const String experienceHead = 'Experience.';

  static const String techSub = 'My stack';
  static const String techHead = 'Technical Skills.';

  static const String educationSub = 'Academic background';
  static const String educationHead = 'Education.';

  static const String feedbacksSub = 'What others say';
  static const String feedbacksHead = 'Testimonials.';

  static const String worksSub = 'My work';
  static const String worksHead = 'Projects.';
  static const String worksBody =
      "These projects highlight my experience building end-to-end applications "
      "with Flutter, Spring Boot, and Spring AI. They cover real-time LLM "
      "token streaming, prompt injection mitigation, Role-Based Access Control "
      "(RBAC), and transactionally consistent REST APIs.";
  static const String contactSub = 'Get in touch';
  static const String contactHead = 'Contact.';

  // ── Contact form labels ───────────────────────────────────────
  static const String contactNameLabel = 'Your Name';
  static const String contactNamePlaceholder = "What's your name?";
  static const String contactEmailLabel = 'Your Email';
  static const String contactEmailPlaceholder = "What's your email?";
  static const String contactMsgLabel = 'Your Message';
  static const String contactMsgPlaceholder = 'What do you want to say?';
}
