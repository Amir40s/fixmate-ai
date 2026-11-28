import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class AppSvg extends StatelessWidget {
  final String asset;
  final double? width;
  final double? height;
  final Color? color;
  final bool themeColor;
  final BoxFit fit;
  final Alignment alignment;

  const AppSvg({
    super.key,
    required this.asset,
    this.width,
    this.height,
    this.color,
    this.themeColor = false,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final tint =
        color ?? (themeColor ? Theme.of(context).colorScheme.onSurface : null);

    return SvgPicture.asset(
      asset,
      width: width?.w,
      height: height?.h,
      fit: fit,
      alignment: alignment,
      colorFilter: tint == null
          ? null
          : ColorFilter.mode(tint, BlendMode.srcIn),
    );
  }
}
