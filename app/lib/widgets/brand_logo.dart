import 'package:flutter/material.dart';

/// Transparent gold Decoriyans lockup (emblem + title) and emblem-only
/// variants. The gold artwork reads on both teal and cream surfaces, so no
/// backing plate is needed.
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.height = 40,
    this.showMark = true,
    this.showTitle = true,
    this.onDark = false,
  });

  final double height;
  final bool showMark;
  final bool showTitle;

  /// Kept for call-site clarity; the gold logo needs no plate on dark
  /// surfaces.
  final bool onDark;

  String get _asset {
    if (showMark && showTitle) return 'assets/brand/logo.png';
    if (showMark) return 'assets/brand/logo_mark.png';
    return 'assets/brand/logo_title.png';
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      _asset,
      height: height,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
    );
  }
}
