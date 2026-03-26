import 'package:music_app/model/settings/app_settings.dart';

abstract class AppSettingsRepository {
 
  Future<AppSettings> load();


  Future<void> save(AppSettings settings);
}
