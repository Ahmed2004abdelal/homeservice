import 'dart:math' as math;

import 'package:flutter/material.dart';

enum ScreenType { mobile, tablet }

class Responsive {
  Responsive._();

  static const double tabletMinShortestSide = 600;

  static const double designWidth = 375;

  static const double minScale = 0.85;
  static const double maxScale = 1.3;

  /// أقصى عرض للمحتوى على التابلت/الآيباد عشان الشاشة متبقاش مفرودة زيادة.
  static const double maxContentWidth = 840;

  /// حدود تكبير خط النظام (إعدادات إمكانية الوصول) لتجنب كسر الـ layout.
  static const double minTextScale = 0.85;
  static const double maxTextScale = 1.2;

  static ScreenType typeOf(BuildContext context) =>
      MediaQuery.sizeOf(context).shortestSide < tabletMinShortestSide
      ? ScreenType.mobile
      : ScreenType.tablet;

  static bool isMobile(BuildContext c) => typeOf(c) == ScreenType.mobile;
  static bool isTablet(BuildContext c) => typeOf(c) == ScreenType.tablet;

  static bool isLandscape(BuildContext c) =>
      MediaQuery.orientationOf(c) == Orientation.landscape;
  static bool isPortrait(BuildContext c) => !isLandscape(c);

  static T value<T>(BuildContext context, {required T mobile, T? tablet}) =>
      isTablet(context) ? (tablet ?? mobile) : mobile;

  static T orientationValue<T>(
    BuildContext context, {
    required T portrait,
    required T landscape,
  }) => isLandscape(context) ? landscape : portrait;

  static double scale(BuildContext context) {
    final shortest = MediaQuery.sizeOf(context).shortestSide;
    return (shortest / designWidth).clamp(minScale, maxScale);
  }

  static int columns(
    BuildContext context, {
    int mobile = 1,
    int tabletPortrait = 2,
    int tabletLandscape = 3,
  }) {
    if (isMobile(context)) return mobile;
    return isLandscape(context) ? tabletLandscape : tabletPortrait;
  }

  static double contentWidth(BuildContext context) =>
      math.min(MediaQuery.sizeOf(context).width, maxContentWidth);

  static Widget clampTextScale(BuildContext context, Widget? child) {
    final mq = MediaQuery.of(context);
    return MediaQuery(
      data: mq.copyWith(
        textScaler: mq.textScaler.clamp(
          minScaleFactor: minTextScale,
          maxScaleFactor: maxTextScale,
        ),
      ),
      child: child ?? const SizedBox.shrink(),
    );
  }
}

class CenteredContent extends StatelessWidget {
  const CenteredContent({
    super.key,
    required this.child,
    this.maxWidth = Responsive.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

extension ResponsiveContext on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  bool get isMobile => Responsive.isMobile(this);
  bool get isTablet => Responsive.isTablet(this);
  bool get isLandscape => Responsive.isLandscape(this);
  bool get isPortrait => Responsive.isPortrait(this);

  double get scale => Responsive.scale(this);

  double sc(double size) => size * Responsive.scale(this);
}

extension ScaledTextStyle on TextStyle {
  TextStyle scaled(BuildContext context) {
    final size = fontSize;
    if (size == null) return this;
    return copyWith(fontSize: size * Responsive.scale(context));
  }
}
