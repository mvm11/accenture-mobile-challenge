import 'package:flutter/material.dart';
import 'package:accenture_mobile_challenge/infrastructure/services/remote_config_service.dart';

class ThemeController extends ChangeNotifier {
  final RemoteConfigService _remoteConfig;

  ThemeController(this._remoteConfig);

  bool get isDarkMode => _remoteConfig.darkModeEnabled;

  ThemeMode get themeMode => isDarkMode ? ThemeMode.dark : ThemeMode.light;
}
