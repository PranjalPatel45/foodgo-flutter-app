import 'package:flutter/material.dart';

import '../core/snackbar.dart';
import '../core/validators.dart';
import '../services/api_exception.dart';
import '../services/auth_service.dart';
import '../widgets/app_text_field.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_header.dart';
import '../widgets/gender_selector.dart';
import '../widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, this.authService});

  final AuthService? authService;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  late final AuthService _authService = widget.authService ?? AuthService();

  String? _gender;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final email = _emailController.text.trim();
    try {
      await _authService.register(
        name: _nameController.text.trim(),
        email: email,
        password: _passwordController.text,
        mobile: _mobileController.text.trim(),
        gender: _gender!,
      );
      if (!mounted) return;
      Navigator.of(context).pop(email);

      // Navigator.of(context).pushAndRemoveUntil(
      //   MaterialPageRoute(builder: (_) => const HomeScreen()),
      //       (_) => false,
      // );

    } on ApiException catch (e) {
      if (!mounted) return;
      showAppSnackBar(context, e.message, isError: true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(
                      title: 'Create account',
                      subtitle: 'Sign up to start ordering',
                    ),
                    AppTextField(
                      controller: _nameController,
                      hint: 'Full name',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.name,
                      validator: Validators.name,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _emailController,
                      hint: 'Email',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _mobileController,
                      hint: 'Mobile number',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      validator: Validators.mobile,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _passwordController,
                      hint: 'Password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                      validator: Validators.password,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _confirmController,
                      hint: 'Confirm password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: Validators.confirmPassword(
                        () => _passwordController.text,
                      ),
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Gender',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    GenderSelector(
                      initialValue: _gender,
                      validator: Validators.gender,
                      onChanged: (value) => _gender = value,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      label: 'Sign up',
                      isLoading: _isLoading,
                      onPressed: _register,
                    ),
                    const SizedBox(height: 16),
                    AuthFooterLink(
                      question: 'Already have an account?',
                      actionLabel: 'Login',
                      onTap: _isLoading
                          ? null
                          : () => Navigator.of(context).pop(),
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
