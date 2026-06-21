import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_providers.dart';
import 'firebase_options.dart';
import 'infrastructure/services/remote_config_service.dart';
import 'ui/controllers/theme_controller.dart';
import 'ui/design_system/foundation/app_theme.dart';
import 'ui/pages/categories/categories_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final remoteConfig = await RemoteConfigService.init();

  runApp(AppProviders(
    remoteConfig: remoteConfig,
    child: const App(),
  ));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeController>().themeMode;

    return MaterialApp(
      title: 'Task Manager',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      debugShowCheckedModeBanner: false,
      home: const CategoriesPage(),
    );
  }
}
