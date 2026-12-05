import 'package:flutter/material.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bodyStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.5);
    final headingStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms of Service'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Terms of Service',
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
                'By using Hissa, you agree to these terms. Please read them once.',
                style: bodyStyle,
              ),
              const SizedBox(height: 20),

              _buildSection(
                heading: '1. Who can use Hissa',
                body:
                    'You must be 18 or older and give true information about yourself.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '2. Your account',
                body:
                    'You sign in with Google. You are responsible for everything that happens on your account, so keep it secure.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '3. What Hissa is',
                body:
                    'Hissa helps you find and talk to possible business partners. We are not part of any deal or partnership you make with another person. We do not promise that you will find a partner or that a partnership will work out.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: '4. Be careful and use your judgment',
                bullets: const [
                  'Check who you are dealing with before you trust them.',
                  'Do not send money or private documents to someone you just met in the app.',
                  'Get advice from a lawyer or accountant before signing any agreement.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: '5. What you must not do',
                bullets: const [
                  'Give false information or pretend to be someone else.',
                  'Cheat, scam or break the law.',
                  'Harass, threaten or abuse others.',
                  'Send spam or collect other people’s details.',
                  'Try to hack or misuse the app.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '6. Your content',
                body:
                    'You own what you post. You allow us to show and store it so the app can work.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '7. Ending your access',
                body:
                    'You can delete your account anytime. We can suspend or remove accounts that break these terms.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '8. Our responsibility',
                body:
                    'Hissa is provided “as is”. We are not responsible for what users say or do, or for the result of any business dealing. Our liability is limited as far as the law allows.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '9. Changes',
                body:
                    'We may update these terms. If we make an important change, we will tell you in the app.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '10. Law',
                body:
                    'These terms follow the laws of India. Disputes will be handled by the courts in New Delhi.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Contact us',
                body: 'sourabhsharma000099@gmail.com',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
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