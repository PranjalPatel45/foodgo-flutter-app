import 'package:flutter/material.dart';

import '../core/snackbar.dart';
import '../core/validators.dart';
import '../services/api_exception.dart';
import '../services/auth_service.dart';
import '../services/user_session.dart';
import '../widgets/app_text_field.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_header.dart';
import '../widgets/primary_button.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.authService});

  final AuthService? authService;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  late final AuthService _authService = widget.authService ?? AuthService();

  bool _isLoading = false;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _openRegister() async {
    final email = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => RegisterScreen(authService: _authService),
      ),
    );
    if (email == null || !mounted) return;
    _identifierController.text = email;
    _passwordController.clear();
    showAppSnackBar(
      context,
      'Account created! Please login to continue.',
      isError: false,
    );
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final data = await _authService.login(
        identifier: _identifierController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      UserSession.saveFromLogin(data);
      showAppSnackBar(context, _welcomeText(), isError: false);
      _identifierController.clear();
      _passwordController.clear();
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (_) => false,
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      showAppSnackBar(context, e.message, isError: true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _welcomeText() {
    final name = UserSession.name;
    return name != null ? 'Welcome back, $name!' : 'Login successful!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AuthHeader(
                      title: 'Welcome back',
                      subtitle: 'Login to your account',
                      image: Image.asset('assets/img/image 1.png', height: 160),
                    ),
                    AppTextField(
                      controller: _identifierController,
                      hint: 'Email or mobile number',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.emailOrMobile,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _passwordController,
                      hint: 'Password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: Validators.password,
                      onSubmitted: (_) => _login(),
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      label: 'Login',
                      isLoading: _isLoading,
                      onPressed: _login,
                    ),
                    const SizedBox(height: 16),
                    AuthFooterLink(
                      question: "Don't have an account?",
                      actionLabel: 'Sign up',
                      onTap: _isLoading ? null : _openRegister,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
