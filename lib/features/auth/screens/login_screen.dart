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

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String _authErrorMessage(Object error) {
    if (error is FirebaseAuthException) {
      return switch (error.code) {
        'invalid-email' => 'Please enter a valid email address.',
        'user-not-found' => 'No account found with this email.',
        'wrong-password' => 'Incorrect password. Please try again.',
        'invalid-credential' => 'Email or password is incorrect.',
        'too-many-requests' => 'Too many attempts. Try again later.',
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

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(authControllerProvider.notifier)
        .login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  Future<void> _googleSignIn() async {
    await ref.read(authControllerProvider.notifier).googleSignIn();
  }

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? _passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (previous, next) {
      if (next.hasError) {
        ToastService.error(
          context,
          message: 'Login Failed',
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
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(40.h),
                const AuthHeader(
                  title: 'Welcome Back!',
                  subtitle: 'Sign in to continue fixing things smarter.',
                ),
                Gap(36.h),
                AuthTextField(
                  label: 'Email Address',
                  hint: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: _emailValidator,
                ),
                Gap(20.h),
                AuthTextField(
                  label: 'Password',
                  hint: 'Enter your password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: _passwordValidator,
                ),
                Gap(10.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () => context.pushNamed(RouteNames.forgotPassword),
                    child: AppText(
                      'Forgot Password?',
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Gap(28.h),
                AppButton(
                  text: 'Sign In',
                  onPressed: _login,
                  isLoading: authState.isLoading,
                ),
                Gap(20.h),
                const AuthDivider(),
                Gap(20.h),
                GoogleSignInButton(
                  isLoading: authState.isLoading,
                  onPressed: _googleSignIn,
                ),
                Gap(28.h),
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      AppText(
                        "Don't have an account? ",
                        fontSize: 14,
                        color: Theme.of(context).hintColor,
                      ),
                      InkWell(
                        onTap: () => context.pushNamed(RouteNames.signup),
                        child: AppText(
                          'Sign Up',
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
