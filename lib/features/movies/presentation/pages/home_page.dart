import 'package:flutter/material.dart';
import '../layouts/responsive_layout.dart';
import 'mobile/home_mobile_page.dart';
import 'tablet/home_tablet_page.dart';
import 'web/home_web_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobile: HomeMobilePage(),
      tablet: HomeTabletPage(),
      web: HomeWebPage(),
    );
  }
}
