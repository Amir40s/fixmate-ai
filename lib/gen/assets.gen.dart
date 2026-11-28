// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/angle_btm_left.svg
  String get angleBtmLeft => 'assets/icons/angle_btm_left.svg';

  /// File path: assets/icons/angle_btm_right.svg
  String get angleBtmRight => 'assets/icons/angle_btm_right.svg';

  /// File path: assets/icons/angle_top_left.svg
  String get angleTopLeft => 'assets/icons/angle_top_left.svg';

  /// File path: assets/icons/angle_top_right.svg
  String get angleTopRight => 'assets/icons/angle_top_right.svg';

  /// File path: assets/icons/camera.svg
  String get camera => 'assets/icons/camera.svg';

  /// File path: assets/icons/car.svg
  String get car => 'assets/icons/car.svg';

  /// File path: assets/icons/cart.svg
  String get cart => 'assets/icons/cart.svg';

  /// File path: assets/icons/computer.svg
  String get computer => 'assets/icons/computer.svg';

  /// File path: assets/icons/delete.svg
  String get delete => 'assets/icons/delete.svg';

  /// File path: assets/icons/discribe_problem.svg
  String get discribeProblem => 'assets/icons/discribe_problem.svg';

  /// File path: assets/icons/document.svg
  String get document => 'assets/icons/document.svg';

  /// File path: assets/icons/gallary.svg
  String get gallary => 'assets/icons/gallary.svg';

  /// File path: assets/icons/go_next.svg
  String get goNext => 'assets/icons/go_next.svg';

  /// File path: assets/icons/home.svg
  String get home => 'assets/icons/home.svg';

  /// File path: assets/icons/home_problem.svg
  String get homeProblem => 'assets/icons/home_problem.svg';

  /// File path: assets/icons/market.svg
  String get market => 'assets/icons/market.svg';

  /// File path: assets/icons/marketplace_tools.svg
  String get marketplaceTools => 'assets/icons/marketplace_tools.svg';

  /// File path: assets/icons/phone.svg
  String get phone => 'assets/icons/phone.svg';

  /// File path: assets/icons/play_video.svg
  String get playVideo => 'assets/icons/play_video.svg';

  /// File path: assets/icons/recent.svg
  String get recent => 'assets/icons/recent.svg';

  /// File path: assets/icons/saved.svg
  String get saved => 'assets/icons/saved.svg';

  /// File path: assets/icons/scan_problem.svg
  String get scanProblem => 'assets/icons/scan_problem.svg';

  /// File path: assets/icons/setting.svg
  String get setting => 'assets/icons/setting.svg';

  /// File path: assets/icons/share.svg
  String get share => 'assets/icons/share.svg';

  /// File path: assets/icons/tools.svg
  String get tools => 'assets/icons/tools.svg';

  /// List of all assets
  List<String> get values => [
    angleBtmLeft,
    angleBtmRight,
    angleTopLeft,
    angleTopRight,
    camera,
    car,
    cart,
    computer,
    delete,
    discribeProblem,
    document,
    gallary,
    goNext,
    home,
    homeProblem,
    market,
    marketplaceTools,
    phone,
    playVideo,
    recent,
    saved,
    scanProblem,
    setting,
    share,
    tools,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/app_icon.png
  AssetGenImage get appIcon =>
      const AssetGenImage('assets/images/app_icon.png');

  /// File path: assets/images/fix_robo.png
  AssetGenImage get fixRobo =>
      const AssetGenImage('assets/images/fix_robo.png');

  /// File path: assets/images/fixmate_oboard_top_banner.png
  AssetGenImage get fixmateOboardTopBanner =>
      const AssetGenImage('assets/images/fixmate_oboard_top_banner.png');

  /// File path: assets/images/onboard_1.png
  AssetGenImage get onboard1 =>
      const AssetGenImage('assets/images/onboard_1.png');

  /// File path: assets/images/onboard_2.png
  AssetGenImage get onboard2 =>
      const AssetGenImage('assets/images/onboard_2.png');

  /// File path: assets/images/onboard_bg.png
  AssetGenImage get onboardBg =>
      const AssetGenImage('assets/images/onboard_bg.png');

  /// File path: assets/images/tool_box.png
  AssetGenImage get toolBox =>
      const AssetGenImage('assets/images/tool_box.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    appIcon,
    fixRobo,
    fixmateOboardTopBanner,
    onboard1,
    onboard2,
    onboardBg,
    toolBox,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
