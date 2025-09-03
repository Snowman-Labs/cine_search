import 'package:flutter/material.dart';

import 'app.dart';
import 'core/services/dependency_injection/injection.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await di.init();
  
  runApp(const CineSearchApp());
}
