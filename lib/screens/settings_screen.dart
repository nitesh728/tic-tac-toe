
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // Replace these placeholders before publishing.
  static const String privacyUrl =
      'https://nitesh728.github.io/mywebsite/privacy/tic-tac-toe.html';

  static const String termsUrl =
'https://nitesh728.github.io/mywebsite/terms/tic-tac-toe.html';

  static const String contactEmail = 'niteshdevcontact@gmail.com';

  Future<void> _openLink(
    BuildContext context,
    String url,
  ) async {
    if (url.contains('YOUR-')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please configure this link before publishing.'),
        ),
      );
      return;
    }

    final uri = Uri.parse(url);

    try {
      final success = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link.')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link.')),
        );
      }
    }
  }

  Future<void> _contact(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: contactEmail,
      queryParameters: {
        'subject': 'Tic Tac Toe App Support',
      },
    );

    if (contactEmail.contains('YOUR-')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please configure your contact email.'),
        ),
      );
      return;
    }

    try {
      await launchUrl(uri);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open email app.'),
          ),
        );
      }
    }
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Tic Tac Toe',
      applicationVersion: '1.0.0',
      applicationLegalese: '© 2026 Tic Tac Toe',
    );
  }

  

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 18,
        bottom: 8,
        left: 4,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            color: AppTheme.primary,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: AppTheme.surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),
        leading: Icon(
          icon,
          color: AppTheme.cyan,
          size: 23,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 12,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.white54,
        ),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SETTINGS',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _sectionTitle('APP INFORMATION'),

            _settingsTile(
              icon: Icons.info_outline,
              title: 'About App',
              subtitle: 'Version and application information',
              onTap: () => _showAbout(context),
            ),

            _sectionTitle('LEGAL & PRIVACY'),

            _settingsTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              subtitle: 'How your information is handled',
              onTap: () => _openLink(context, privacyUrl),
            ),

             _settingsTile(
              icon: Icons.description_outlined,
              title: 'Terms of Use',
              subtitle: 'Application usage terms',
              onTap: () => _openLink(context, termsUrl),
            ),



            _sectionTitle('SUPPORT'),

            _settingsTile(
              icon: Icons.mail_outline,
              title: 'Contact Us',
              subtitle: 'Feedback and support',
              onTap: () => _contact(context),
            ),

            const SizedBox(height: 30),

            const Center(
              child: Column(
                children: [
                  Icon(
                    Icons.grid_3x3,
                    color: AppTheme.primary,
                    size: 35,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'TIC TAC TOE',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
