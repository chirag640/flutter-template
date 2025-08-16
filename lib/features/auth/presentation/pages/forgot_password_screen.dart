import 'package:flutter/material.dart';
import '../../../../core/widgets/adaptive_widgets.dart';
import '../../../../core/widgets/responsive_widgets.dart';
// Localization removed - using hard-coded English strings

/// Forgot password screen
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isEmailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AdaptiveAppBar(
        title: const Text('Reset Password'),
        backgroundColor: Colors.transparent,
      ),
      body: ResponsiveSafeArea(
        child: ResponsiveContainer(
          child: _isEmailSent ? _buildSuccessView() : _buildFormView(),
        ),
      ),
    );
  }

  Widget _buildFormView() {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Column(
            children: [
              Icon(
                Icons.lock_reset,
                size: 64,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 24),
              ResponsiveText(
                'Reset Password',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ResponsiveText(
                'Enter your email address and we\'ll send you a link to reset your password.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),

          const SizedBox(height: 48),

          // Email field
          AdaptiveTextField(
            controller: _emailController,
            placeholder: 'Email',
            keyboardType: TextInputType.emailAddress,
            prefixIcon: const Icon(Icons.email_outlined),
          ),

          const SizedBox(height: 24),

          // Send reset link button
          AdaptiveButton(
            onPressed: _isLoading ? null : _handleSendResetLink,
            isLoading: _isLoading,
            loadingText: 'Sending...',
            child: const Text('Reset Password'),
          ),

          const SizedBox(height: 16),

          // Back to login
          Center(
            child: AdaptiveTextButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
              child: const Text('Back to Login'),
            ),
          ),
        ],
      ),
    );
  }

    Widget _buildSuccessView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.mark_email_read,
          size: 64,
          color: Colors.green,
        ),
        const SizedBox(height: 24),
        ResponsiveText(
          'Reset Email Sent',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 16),
        ResponsiveText(
          'We\'ve sent a password reset link to ${_emailController.text}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        AdaptiveButton(
          onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          child: const Text('Back to Login'),
        ),
        const SizedBox(height: 16),
        AdaptiveTextButton(
          onPressed: () => setState(() => _isEmailSent = false),
          child: const Text('Resend Email'),
        ),
      ],
    );
  }

  Future<void> _handleSendResetLink() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
        _isEmailSent = true;
      });
    }
  }
}
