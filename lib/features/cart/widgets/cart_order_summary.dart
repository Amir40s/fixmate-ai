import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class CartOrderSummary extends StatelessWidget {
  final double subtotal;
  final double shipping;

  const CartOrderSummary({
    super.key,
    required this.subtotal,
    required this.shipping,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        children: [
          _SummaryRow(
            title: 'Subtotal',
            value: '\$${subtotal.toStringAsFixed(2)}',
          ),
          Gap(12.h),
          _SummaryRow(
            title: 'Shipping',
            value: '\$${shipping.toStringAsFixed(2)}',
          ),
          Gap(12.h),
          Divider(
            color: colors.outlineVariant.withValues(alpha: 0.3),
            height: 1,
          ),
          Gap(12.h),
          _SummaryRow(
            title: 'Total',
            value: '\$${(subtotal + shipping).toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String title;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.title,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          title,
          fontSize: isTotal ? 12 : 11,
          fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
          color: isTotal ? colors.onSurface : colors.onSurfaceVariant,
        ),
        AppText(
          value,
          fontSize: isTotal ? 12 : 11,
          fontWeight: isTotal ? FontWeight.w700 : FontWeight.w400,
          color: isTotal ? colors.primary : colors.onSurface,
        ),
      ],
    );
  }
}
