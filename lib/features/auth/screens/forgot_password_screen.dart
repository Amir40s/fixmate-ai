import 'package:fixmate_ai/core/widgets/app_button.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/auth/controller/auth_controller.dart';
import 'package:fixmate_ai/features/auth/widgets/auth_header.dart';
import 'package:fixmate_ai/features/auth/widgets/auth_text_field.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isSending = false;
  String? _message;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
      return 'Enter a valid email';
    }
    return null;
  }

  Future<void> _sendResetEmail() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSending = true;
      _message = null;
      _error = null;
    });

    try {
      await ref
          .read(authControllerProvider.notifier)
          .forgotPassword(email: _emailController.text.trim());

      if (!mounted) return;

      setState(() {
        _message = 'If an account exists, a reset email will be sent.';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
      });
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => context.pop(),
                  child: Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: Theme.of(context).dividerColor),
                    ),
                    child: Icon(Icons.arrow_back, size: 20.r),
                  ),
                ),
                Gap(40.h),
                const AuthHeader(
                  title: 'Forgot Password?',
                  subtitle: 'Enter your email address and we will send you instructions to reset your password.',
                ),
                Gap(32.h),
                AuthTextField(
                  label: 'Email Address',
                  hint: 'Enter your registered email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: _validateEmail,
                ),
                Gap(28.h),
                AppButton(
                  text: 'Send Reset Link',
                  onPressed: _sendResetEmail,
                  isLoading: _isSending,
                ),
                if (_message != null) ...[
                  Gap(16.h),
                  AppText(
                    _message!,
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ],
                if (_error != null) ...[
                  Gap(16.h),
                  AppText(
                    _error!,
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
