import 'package:music_app/data/repositories/settings/app_settings_repository.dart';
import 'package:music_app/model/settings/app_settings.dart';

class AppSettingsRepositoryMock extends AppSettingsRepository {
  @override
  Future<AppSettings> load() async {
    print("Loading app settings from local preferences...");
    return AppSettings(themeColor: ThemeColor.blue);
  }

  @override
  Future<void> save(AppSettings settings) async {
    print("Saving app settings to local preferences...");
    // Later..
  }
}
