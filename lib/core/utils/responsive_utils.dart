import 'package:flutter/material.dart';

/// Utility class for responsive design
/// Makes all dimensions dynamic based on screen size
class ResponsiveUtils {
  final BuildContext context;

  ResponsiveUtils(this.context);

  /// Get screen width
  double get width => MediaQuery.of(context).size.width;

  /// Get screen height
  double get height => MediaQuery.of(context).size.height;

  /// Get percentage of screen width
  double widthPercent(double percent) => width * (percent / 100);

  /// Get percentage of screen height
  double heightPercent(double percent) => height * (percent / 100);

  /// Responsive width based on design width (e.g., 375 for iPhone)
  /// Usage: rw(16) means 16 pixels on a 375px wide screen
  double rw(double designWidth, {double baseWidth = 375}) {
    return (width / baseWidth) * designWidth;
  }

  /// Responsive height based on design height (e.g., 812 for iPhone)
  /// Usage: rh(20) means 20 pixels on a 812px tall screen
  double rh(double designHeight, {double baseHeight = 812}) {
    return (height / baseHeight) * designHeight;
  }

  /// Responsive font size
  double fontSize(double size, {double baseWidth = 375}) {
    return (width / baseWidth) * size;
  }

  /// Get responsive spacing
  double spacing(double size) => rw(size);
}

/// Extension on BuildContext for easy access
extension ResponsiveExtension on BuildContext {
  ResponsiveUtils get responsive => ResponsiveUtils(this);

  /// Quick access to screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Quick access to screen height
  double get screenHeight => MediaQuery.of(this).size.height;
}
