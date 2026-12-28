import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_3d/utils/app_toast.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_config.dart';
import '../../utils/responsive.dart';
import '../atoms/section_header.dart';
import '../canvas/earth_3d.dart';

/// Mirrors sections/Contact.tsx — form + Earth 3D model.
class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      await FirebaseFirestore.instance.collection('contacts').add({
        'name': _nameCtrl.text,
        'email': _emailCtrl.text,
        'message': _messageCtrl.text,
        'createdAt': Timestamp.now(),
      });

      _nameCtrl.clear();
      _emailCtrl.clear();
      _messageCtrl.clear();

      if (mounted) {
        AppToast.showSuccess(context, "Message sent successfully!");
      }
    } catch (e) {
      if (mounted) {
        AppToast.showError(context, "Failed to send message");
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    final form = _ContactForm(
      formKey: _formKey,
      nameCtrl: _nameCtrl,
      emailCtrl: _emailCtrl,
      messageCtrl: _messageCtrl,
      loading: _loading,
      onSubmit: _submit,
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 800.ms)
        .slideX(begin: -0.3, delay: 200.ms, duration: 800.ms);

    final earth = const SizedBox(
      height: 400,
      child: Earth3D(),
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 800.ms)
        .slideX(begin: 0.3, delay: 200.ms, duration: 800.ms);

    return isDesktop
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: form),
              const SizedBox(width: 40),
              Expanded(flex: 2, child: earth),
            ],
          )
        : SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Column(
                children: [
                  form,
                  const SizedBox(height: 40),
                  earth,
                ],
              ),
            ),
          );
  }
}

class _ContactForm extends StatelessWidget {
  const _ContactForm({
    required this.formKey,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.messageCtrl,
    required this.loading,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController messageCtrl;
  final bool loading;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.black100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                subtitle: AppConfig.contactSub,
                title: AppConfig.contactHead,
                animate: false,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  _ContactChip(
                    icon: Icons.location_on_outlined,
                    label: AppConfig.location,
                  ),
                  _ContactChip(
                    icon: Icons.email_outlined,
                    label: AppConfig.email,
                    onTap: () => launchUrl(
                      Uri.parse('mailto:${AppConfig.email}'),
                    ),
                  ),
                  _ContactChip(
                    icon: Icons.phone_outlined,
                    label: AppConfig.phone,
                    onTap: () => launchUrl(
                      Uri.parse('tel:${AppConfig.phone.replaceAll(' ', '')}'),
                    ),
                  ),
                  _ContactChip(
                    icon: Icons.code_rounded,
                    label: 'github.com/kupendraV39',
                    onTap: () => launchUrl(Uri.parse(AppConfig.githubUrl)),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              _FormField(
                label: AppConfig.contactNameLabel,
                placeholder: AppConfig.contactNamePlaceholder,
                controller: nameCtrl,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 24),

              _FormField(
                label: AppConfig.contactEmailLabel,
                placeholder: AppConfig.contactEmailPlaceholder,
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Please enter your email';
                  if (!v.contains('@')) return 'Please enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 24),

              _FormField(
                label: AppConfig.contactMsgLabel,
                placeholder: AppConfig.contactMsgPlaceholder,
                controller: messageCtrl,
                maxLines: 7,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Please enter a message' : null,
              ),
              const SizedBox(height: 32),

              SizedBox(
                child: ElevatedButton(
                  onPressed: loading ? null : onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tertiary,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    loading ? 'Sending...' : 'Send',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20), // 👈 prevents bottom cut
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactChip extends StatelessWidget {
  const _ContactChip({
    required this.icon,
    required this.label,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final child = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.tertiary,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondary.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: AppColors.white100,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return child;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: onTap, child: child),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.label,
    required this.placeholder,
    required this.controller,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
  });

  final String label;
  final String placeholder;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: AppColors.white,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style: GoogleFonts.poppins(color: AppColors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: GoogleFonts.poppins(
              color: AppColors.secondary,
              fontSize: 14,
            ),
            filled: true,
            fillColor: AppColors.tertiary,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }
}
