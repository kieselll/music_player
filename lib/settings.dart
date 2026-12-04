import 'package:shared_preferences/shared_preferences.dart';

final _prefs = SharedPreferencesAsync();

Future<void> saveMusicFolder(String address) async {
  await _prefs.setString('music_folder', address);
}

Future<String?> loadMusicFolder() async {
  return await _prefs.getString('music_folder');
}

Future<bool> hasMusicFolder() async {
  if  (! await _prefs.containsKey('music_folder')){return false;}
  if (await _prefs.getString('music_folder') == null){return false;}
  return true;
}