import 'package:flutter/material.dart';
import '../../../../core/widgets/adaptive_widgets.dart';
import '../../../../core/widgets/responsive_widgets.dart';

/// Simple signup screen placeholder
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AdaptiveAppBar(title: const Text('Sign Up')),
      body: ResponsiveSafeArea(
        child: ResponsiveContainer(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.person_add, size: 64),
                const SizedBox(height: 16),
                AdaptiveTextField(
                  controller: _nameController,
                  placeholder: 'Full name',
                ),
                const SizedBox(height: 12),
                AdaptiveTextField(
                  controller: _emailController,
                  placeholder: 'Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                AdaptiveTextField(
                  controller: _passwordController,
                  placeholder: 'Password',
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                AdaptiveButton(
                  onPressed: _isLoading ? null : _handleSignup,
                  isLoading: _isLoading,
                  loadingText: 'Creating...',
                  child: const Text('Create Account'),
                ),
                const SizedBox(height: 12),
                Center(
                  child: AdaptiveTextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                    child: const Text('Already have an account? Log in'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleSignup() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isLoading = false);
    Navigator.pushReplacementNamed(context, '/');
  }
}
