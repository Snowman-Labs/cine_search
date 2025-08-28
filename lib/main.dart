import 'package:flutter/material.dart';

import 'app.dart';
import 'core/services/dependency_injection/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await ServiceLocator.init();
  
  runApp(const CineSearchApp());
}
