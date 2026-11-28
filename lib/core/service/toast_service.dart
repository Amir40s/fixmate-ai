import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

class ToastService {
  ToastService._();

  static void success(
    BuildContext context, {
    required String message,
    String? description,
  }) {
    _show(
      context,
      message: message,
      description: description,
      type: ToastificationType.success,
      color: AppColors.success,
      icon: Icons.check_circle_rounded,
    );
  }

  static void error(
    BuildContext context, {
    required String message,
    String? description,
  }) {
    _show(
      context,
      message: message,
      description: description,
      type: ToastificationType.error,
      color: AppColors.error,
      icon: Icons.error_rounded,
    );
  }

  static void warning(
    BuildContext context, {
    required String message,
    String? description,
  }) {
    _show(
      context,
      message: message,
      description: description,
      type: ToastificationType.warning,
      color: AppColors.orange,
      icon: Icons.warning_rounded,
    );
  }

  static void info(
    BuildContext context, {
    required String message,
    String? description,
  }) {
    _show(
      context,
      message: message,
      description: description,
      type: ToastificationType.info,
      color: AppColors.skyBlue,
      icon: Icons.info_rounded,
    );
  }

  static void _show(
    BuildContext context, {
    required String message,
    String? description,
    required ToastificationType type,
    required Color color,
    required IconData icon,
  }) {
    toastification.show(
      context: context,
      type: type,
      style: ToastificationStyle.flat,
      alignment: Alignment.topCenter,
      title: Text(
        message,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      description: description != null
          ? Text(
              description,
              style: const TextStyle(
                fontSize: 12,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            )
          : null,
      icon: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      backgroundColor: AppColors.card,
      foregroundColor: AppColors.textPrimary,
      borderSide: BorderSide(color: color.withValues(alpha: 0.25), width: 1),
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 350),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}
