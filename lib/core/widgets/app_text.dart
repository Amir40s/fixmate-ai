import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextStyle? style;
  final bool softWrap;
  final double? height;
  final String? fontFamily;
  final TextDecoration? decoration;

  const AppText(
    this.text, {
    super.key,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.style,
    this.softWrap = true,
    this.height,
    this.fontFamily,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.ellipsis,
      softWrap: softWrap,
      style: (style ?? theme.textTheme.bodyMedium ?? const TextStyle())
          .copyWith(
            fontSize: fontSize?.sp,
            color: color ?? theme.colorScheme.onSurface,
            fontWeight: fontWeight ?? FontWeight.w500,
            height: height,
            fontFamily: fontFamily,
            decoration: decoration,
          ),
    );
  }
}
