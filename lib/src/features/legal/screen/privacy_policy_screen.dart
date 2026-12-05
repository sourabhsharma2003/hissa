import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bodyStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.5);
    final headingStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy Policy',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Last updated: December 5, 2026',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Your privacy matters to us. Here is a simple summary of how Hissa handles your information.',
                style: bodyStyle,
              ),
              const SizedBox(height: 20),

              _buildBulletSection(
                heading: 'What we collect',
                bullets: const [
                  'From your Google account: your name, email, profile photo and Google ID. We never see your Google password.',
                  'From you: the profile details you add, like your business, industry, skills, city and what you are looking for.',
                  'From your device: basic technical data like app version and crash reports, so we can fix problems.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: 'How we use it',
                bullets: const [
                  'To create your account and sign you in.',
                  'To show your profile to other people and suggest business partners for you.',
                  'To keep Hissa safe and make it better.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: 'Who can see it',
                bullets: const [
                  'Other Hissa users can see your name, photo and the profile details you add.',
                  'Our service providers (Supabase for data storage and Google for sign-in) handle data for us, only to run the app.',
                  'We share data with authorities only when the law requires it.',
                  'We never sell your personal information.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: 'Your control',
                bullets: const [
                  'Edit your profile anytime in the app.',
                  'Delete your account and data anytime from Settings or by emailing us.',
                  'Ask us for a copy of your data or correct it by writing to us.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Security',
                body:
                    'We protect your data with encryption and access controls. Please keep your Google account safe too.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Age',
                body: 'Hissa is only for people 18 and older.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Contact us',
                body: 'Questions or requests: sourabhsharma000099@gmail.com',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              Text(
                'By using Hissa, you agree to this policy.',
                style: bodyStyle,
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String heading,
    required String body,
    required TextStyle? headingStyle,
    required TextStyle? bodyStyle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading, style: headingStyle),
          const SizedBox(height: 6),
          Text(body, style: bodyStyle),
        ],
      ),
    );
  }

  Widget _buildBulletSection({
    required String heading,
    required List<String> bullets,
    required TextStyle? headingStyle,
    required TextStyle? bodyStyle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading, style: headingStyle),
          const SizedBox(height: 6),
          for (final item in bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('•  ', style: bodyStyle),
                  Expanded(child: Text(item, style: bodyStyle)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}