import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_config.dart';
import '../../constants/app_data.dart';
import '../../utils/responsive.dart';
import '../atoms/section_header.dart';

/// Displays technical skills grouped into the resume's 5 categories.
class TechSection extends StatefulWidget {
  const TechSection({super.key});

  @override
  State<TechSection> createState() => _TechSectionState();
}

class _TechSectionState extends State<TechSection> {
  bool _visible = false;

  static const List<IconData> _categoryIcons = [
    Icons.devices_rounded,
    Icons.dns_rounded,
    Icons.storage_rounded,
    Icons.security_rounded,
    Icons.verified_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);

    return VisibilityDetector(
      key: const Key('tech-section'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1 && !_visible) {
          setState(() => _visible = true);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            subtitle: AppConfig.techSub,
            title: AppConfig.techHead,
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 20.0;
              final crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);
              final cardWidth =
                  (constraints.maxWidth - spacing * (crossAxisCount - 1)) /
                      crossAxisCount;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: skillCategories.asMap().entries.map((entry) {
                  final i = entry.key;
                  final category = entry.value;
                  return SizedBox(
                    width: cardWidth,
                    child: _SkillCategoryCard(
                      category: category,
                      icon: _categoryIcons[i % _categoryIcons.length],
                      index: i,
                      visible: _visible,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatelessWidget {
  const _SkillCategoryCard({
    required this.category,
    required this.icon,
    required this.index,
    required this.visible,
  });

  final SkillCategory category;
  final IconData icon;
  final int index;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.tertiary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.accent.withOpacity(0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.accent, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  category.title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: category.skills.map((skill) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.secondary.withOpacity(0.25),
                  ),
                ),
                child: Text(
                  skill,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.white100,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    )
        .animate(target: visible ? 1 : 0)
        .fadeIn(
          delay: Duration(milliseconds: index * 100),
          duration: 500.ms,
        )
        .slideY(
          begin: 0.15,
          delay: Duration(milliseconds: index * 100),
          duration: 500.ms,
          curve: Curves.easeOut,
        );
  }
}
