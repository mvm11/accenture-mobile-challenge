import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigService {
  static const _darkModeKey = 'dark_mode_enabled';

  final FirebaseRemoteConfig _rc;

  RemoteConfigService(this._rc);

  static Future<RemoteConfigService> init() async {
    final rc = FirebaseRemoteConfig.instance;

    await rc.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: const Duration(minutes: 1),
      ),
    );

    // Defaults used before the first successful fetch.
    await rc.setDefaults({_darkModeKey: false});

    try {
      await rc.fetchAndActivate();
    } catch (_) {
      // Offline or quota exceeded — defaults stay active, app still works.
    }

    return RemoteConfigService(rc);
  }

  bool get darkModeEnabled => _rc.getBool(_darkModeKey);
}
