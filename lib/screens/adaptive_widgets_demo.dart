import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../core/widgets/adaptive_widgets.dart';
import '../core/utils/platform_utils.dart';

class AdaptiveWidgetsDemo extends StatefulWidget {
  const AdaptiveWidgetsDemo({super.key});

  @override
  State<AdaptiveWidgetsDemo> createState() => _AdaptiveWidgetsDemoState();
}

class _AdaptiveWidgetsDemoState extends State<AdaptiveWidgetsDemo> {
  bool _switchValue = false;
  bool _checkboxValue = false;
  double _sliderValue = 0.5;
  double _progressValue = 0.7;
  int _segmentedValue = 0;
  int _bottomNavIndex = 0;
  bool _isLoading = false;

  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AdaptiveAppBar(
        title: const Text('Adaptive Widgets Demo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showAdaptiveDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Platform Detection'),
            AdaptiveCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Current Platform: ${PlatformUtils.isIOS ? 'iOS' : 'Android/Material'}'),
                  const SizedBox(height: 8),
                  Text('Device Type: ${PlatformUtils.isMobile ? 'Mobile' : 'Desktop'}'),
                  const SizedBox(height: 8),
                  Text('Screen Size: ${PlatformUtils.getScreenSize(context).name}'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Buttons'),
            AdaptiveCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AdaptiveButton(
                          onPressed: _isLoading ? null : () {
                            setState(() => _isLoading = true);
                            Future.delayed(const Duration(seconds: 2), () {
                              setState(() => _isLoading = false);
                            });
                          },
                          type: AdaptiveButtonType.filled,
                          isLoading: _isLoading,
                          loadingText: 'Loading...',
                          child: const Text('Filled Button'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: AdaptiveButton(
                          onPressed: () {},
                          type: AdaptiveButtonType.outlined,
                          child: const Text('Outlined Button'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AdaptiveButton(
                          onPressed: () {},
                          type: AdaptiveButtonType.text,
                          child: const Text('Text Button'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: AdaptiveButton(
                          onPressed: () {},
                          type: AdaptiveButtonType.filled,
                          isDestructive: true,
                          child: const Text('Destructive Button'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Text Fields'),
            AdaptiveCard(
              child: Column(
                children: [
                  AdaptiveTextField(
                    controller: _textController,
                    label: 'Email Address',
                    placeholder: 'Enter your email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                  const SizedBox(height: 16),
                  AdaptiveTextField(
                    label: 'Password',
                    placeholder: 'Enter your password',
                    obscureText: true,
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: const Icon(Icons.visibility_outlined),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Controls'),
            AdaptiveCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text('Enable notifications'),
                      const Spacer(),
                      AdaptiveSwitch(
                        value: _switchValue,
                        onChanged: (value) => setState(() => _switchValue = value),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      AdaptiveCheckbox(
                        value: _checkboxValue,
                        onChanged: (value) => setState(() => _checkboxValue = value ?? false),
                      ),
                      const SizedBox(width: 8),
                      const Text('I agree to the terms and conditions'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Volume: ${(_sliderValue * 100).round()}%'),
                      AdaptiveSlider(
                        value: _sliderValue,
                        onChanged: (value) => setState(() => _sliderValue = value),
                        min: 0.0,
                        max: 1.0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Progress Indicators'),
            AdaptiveCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Loading Indicator:'),
                  const SizedBox(height: 8),
                  const Center(child: AdaptiveLoadingIndicator()),
                  const SizedBox(height: 16),
                  Text('Progress: ${(_progressValue * 100).round()}%'),
                  const SizedBox(height: 8),
                  AdaptiveProgressIndicator(value: _progressValue),
                ],
              ),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Segmented Control'),
            AdaptiveCard(
              child: AdaptiveSegmentedControl<int>(
                children: const {
                  0: Text('First'),
                  1: Text('Second'),
                  2: Text('Third'),
                },
                groupValue: _segmentedValue,
                onValueChanged: (value) => setState(() => _segmentedValue = value ?? 0),
              ),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('List Items'),
            AdaptiveCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  AdaptiveListTile(
                    leading: const Icon(Icons.person_outline),
                    title: const Text('Profile'),
                    subtitle: const Text('Manage your account'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  AdaptiveListTile(
                    leading: const Icon(Icons.settings_outlined),
                    title: const Text('Settings'),
                    subtitle: const Text('App preferences'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  AdaptiveListTile(
                    leading: const Icon(Icons.help_outline),
                    title: const Text('Help & Support'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100), // Extra space for bottom navigation
          ],
        ),
      ),
      bottomNavigationBar: AdaptiveBottomNavigationBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) => setState(() => _bottomNavIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  void _showAdaptiveDialog(BuildContext context) {
    AdaptiveDialog.show(
      context: context,
      builder: (context) => AdaptiveDialog(
        title: const Text('Platform Adaptive'),
        content: Text(
          'This dialog automatically adapts to the platform. '
          'On iOS, it shows a Cupertino dialog, and on Android/Material, it shows a Material dialog.\n\n'
          'Current platform: ${PlatformUtils.isIOS ? 'iOS (Cupertino)' : 'Android (Material)'}',
        ),
        actions: [
          AdaptiveButton(
            onPressed: () => Navigator.of(context).pop(),
            type: AdaptiveButtonType.text,
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
