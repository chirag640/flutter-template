import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/widgets/adaptive_widgets.dart';
import '../../../../core/widgets/responsive_widgets.dart';
// Localization removed - using hard-coded English strings

/// Settings screen with theme and preferences
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
  // localization removed
    return AdaptiveScaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ResponsiveSafeArea(
        child: ResponsiveContainer(
          child: Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return ListView(
                children: [
                  // Theme section
                  _SettingsSection(
                    title: 'Theme',
                    children: [
                      _SettingsTile(
                        leading: Icon(
                          themeProvider.isDarkMode
                              ? Icons.dark_mode
                              : Icons.light_mode,
                        ),
                        title: 'Change Theme',
                        subtitle: themeProvider.getThemeDisplayName(),
                        trailing: DropdownButton<ThemeMode>(
                          value: themeProvider.themeMode,
                          onChanged: (ThemeMode? newValue) {
                            if (newValue != null) {
                              themeProvider.setThemeMode(newValue);
                            }
                          },
                          items: [
                            DropdownMenuItem(
                              value: ThemeMode.light,
                              child: const Text('Light'),
                            ),
                            DropdownMenuItem(
                              value: ThemeMode.dark,
                              child: const Text('Dark'),
                            ),
                            DropdownMenuItem(
                              value: ThemeMode.system,
                              child: const Text('System'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // App Info section
                  _SettingsSection(
                    title: 'App Info',
                    children: [
                      _SettingsTile(
                        leading: const Icon(Icons.info_outline),
                        title: 'About',
                        subtitle: 'Version 1.0.0',
                        onTap: () => _showAboutDialog(context),
                      ),
                      _SettingsTile(
                        leading: const Icon(Icons.help_outline),
                        title: 'Help & Support',
                        subtitle: 'Get help and contact support',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        leading: const Icon(Icons.privacy_tip_outlined),
                        title: 'Privacy Policy',
                        subtitle: 'Read our privacy policy',
                        onTap: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Account section
                  _SettingsSection(
                    title: 'Account',
                    children: [
                      _SettingsTile(
                        leading: const Icon(Icons.person_outline),
                        title: 'Profile',
                        subtitle: 'Manage your profile',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        leading: const Icon(Icons.logout, color: Colors.red),
                        title: 'Logout',
                        subtitle: 'Sign out of your account',
                        onTap: () => _showLogoutDialog(context),
                        titleColor: Colors.red,
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AdaptiveDialog(
        title: const Text('About'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Flutter Setup Template'),
            SizedBox(height: 8),
            Text('Version: 1.0.0'),
            SizedBox(height: 8),
            Text('A comprehensive Flutter template with platform-adaptive design, theming, and best practices.'),
          ],
        ),
        actions: [
          AdaptiveTextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AdaptiveDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          AdaptiveTextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          AdaptiveTextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

/// Settings section widget
class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ResponsiveText(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
        Card(
          margin: EdgeInsets.zero,
          child: Column(children: children),
        ),
      ],
    );
  }
}

/// Settings tile widget
class _SettingsTile extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? titleColor;

  const _SettingsTile({
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leading,
      title: ResponsiveText(
        title,
        style: TextStyle(
          color: titleColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null
          ? ResponsiveText(
              subtitle!,
              style: TextStyle(color: Colors.grey[600]),
            )
          : null,
      trailing: trailing,
      onTap: onTap,
    );
  }
}
