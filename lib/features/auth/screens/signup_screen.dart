import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/service/toast_service.dart';
import 'package:fixmate_ai/core/widgets/app_button.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/auth/controller/auth_controller.dart';
import 'package:fixmate_ai/features/auth/widgets/auth_divider.dart';
import 'package:fixmate_ai/features/auth/widgets/auth_header.dart';
import 'package:fixmate_ai/features/auth/widgets/auth_text_field.dart';
import 'package:fixmate_ai/features/auth/widgets/google_sign_in_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Name is required';
    if (value.trim().length < 2) return 'Name is too short';
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Minimum 8 characters required';
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Confirm your password';
    if (value != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  String _authErrorMessage(Object error) {
    if (error is FirebaseAuthException) {
      return switch (error.code) {
        'email-already-in-use' => 'This email is already registered.',
        'invalid-email' => 'Please enter a valid email address.',
        'weak-password' => 'Your password is too weak.',
        'network-request-failed' => 'Check your internet connection.',
        'account-exists-with-different-credential' =>
          'This email is registered with another sign-in method.',
        'operation-not-allowed' => 'This sign-in method is currently disabled.',
        'popup-closed-by-user' => 'Google sign-in was cancelled.',
        'cancelled' => 'Google sign-in was cancelled.',
        _ => error.message ?? 'Authentication failed. Please try again.',
      };
    }

    return 'Something went wrong. Please try again.';
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(authControllerProvider.notifier)
        .signup(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  Future<void> _googleSignIn() async {
    await ref.read(authControllerProvider.notifier).googleSignIn();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (previous, next) {
      if (next.hasError) {
        ToastService.error(
          context,
          message: 'Authentication Failed',
          description: _authErrorMessage(next.error!),
        );
      } else if (next.hasValue && next.value != null && !next.isLoading) {
        context.go(RoutePath.home);
      }
    });

    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 22.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeader(
                  title: 'Create Account',
                  subtitle: 'Join FixMate AI and solve problems smarter.',
                ),
                Gap(32.h),
                AuthTextField(
                  label: 'Full Name',
                  hint: 'Enter your name',
                  controller: _nameController,
                  validator: _validateName,
                ),
                Gap(20.h),
                AuthTextField(
                  label: 'Email Address',
                  hint: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: _validateEmail,
                ),
                Gap(20.h),
                AuthTextField(
                  label: 'Password',
                  hint: 'Create a password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: _validatePassword,
                ),
                Gap(20.h),
                AuthTextField(
                  label: 'Confirm Password',
                  hint: 'Re-enter your password',
                  controller: _confirmPasswordController,
                  isPassword: true,
                  validator: _validateConfirmPassword,
                ),
                Gap(28.h),
                AppButton(
                  text: 'Create Account',
                  onPressed: _signup,
                  isLoading: authState.isLoading,
                ),
                Gap(20.h),
                const AuthDivider(),
                Gap(20.h),
                GoogleSignInButton(
                  isLoading: authState.isLoading,
                  onPressed: _googleSignIn,
                ),
                Gap(20.h),
                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      AppText(
                        'Already have an account? ',
                        fontSize: 14,
                        color: Theme.of(context).hintColor,
                      ),
                      InkWell(
                        onTap: () => context.pushNamed(RouteNames.login),
                        child: AppText(
                          'Sign In',
                          fontSize: 14,
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
