import 'package:flutter/material.dart';

enum DeviceType { mobile, tablet, web }

class ResponsiveUtils {
  static const double mobileMaxWidth = 768;
  static const double tabletMaxWidth = 1024;

  static DeviceType getDeviceType(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    if (screenWidth < mobileMaxWidth) {
      return DeviceType.mobile;
    } else if (screenWidth < tabletMaxWidth) {
      return DeviceType.tablet;
    } else {
      return DeviceType.web;
    }
  }

  static bool isMobile(BuildContext context) => getDeviceType(context) == DeviceType.mobile;
  static bool isTablet(BuildContext context) => getDeviceType(context) == DeviceType.tablet;
  static bool isWeb(BuildContext context) => getDeviceType(context) == DeviceType.web;

  static double getScreenWidth(BuildContext context) => MediaQuery.of(context).size.width;
  static double getScreenHeight(BuildContext context) => MediaQuery.of(context).size.height;

  // Padding responsivo
  static double getHorizontalPadding(BuildContext context) {
    final screenWidth = getScreenWidth(context);
    
    switch (getDeviceType(context)) {
      case DeviceType.mobile:
        return 16.0;
      case DeviceType.tablet:
        return 32.0;
      case DeviceType.web:
        // Scale padding based on screen width for better proportions
        if (screenWidth > 1600) return 120.0;
        if (screenWidth > 1400) return 100.0;
        if (screenWidth > 1200) return 80.0;
        return 64.0;
    }
  }

  // Grid responsivo
  static int getGridColumns(BuildContext context) {
    switch (getDeviceType(context)) {
      case DeviceType.mobile:
        return 2;
      case DeviceType.tablet:
        return 3;
      case DeviceType.web:
        return 4;
    }
  }

  // Container max width para web
  static double getMaxWidth(BuildContext context) {
    if (isWeb(context)) {
      final screenWidth = getScreenWidth(context);
      // Dynamic max width based on screen size
      if (screenWidth > 1600) return 1400.0;
      if (screenWidth > 1400) return 1200.0;
      return 1200.0;
    }
    return double.infinity;
  }

  // Vertical spacing responsivo
  static double getVerticalSpacing(BuildContext context) {
    switch (getDeviceType(context)) {
      case DeviceType.mobile:
        return 24.0;
      case DeviceType.tablet:
        return 32.0;
      case DeviceType.web:
        final screenWidth = getScreenWidth(context);
        if (screenWidth > 1400) return 48.0;
        return 40.0;
    }
  }

  // Section spacing para diferentes tamanhos
  static double getSectionSpacing(BuildContext context) {
    switch (getDeviceType(context)) {
      case DeviceType.mobile:
        return 32.0;
      case DeviceType.tablet:
        return 48.0;
      case DeviceType.web:
        final screenWidth = getScreenWidth(context);
        if (screenWidth > 1400) return 80.0;
        return 64.0;
    }
  }
}
