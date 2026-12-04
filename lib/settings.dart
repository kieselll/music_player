import 'package:shared_preferences/shared_preferences.dart';

final _prefs = SharedPreferencesAsync();

Future<void> saveMusicFolder(String address) async {
  await _prefs.setString('music_folder', address);
}

Future<String?> loadMusicFolder() async {
  return await _prefs.getString('music_folder');
}
