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
    switch (getDeviceType(context)) {
      case DeviceType.mobile:
        return 16.0;
      case DeviceType.tablet:
        return 32.0;
      case DeviceType.web:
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
      return 1200.0;
    }
    return double.infinity;
  }
}
