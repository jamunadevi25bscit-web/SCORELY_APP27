import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

class PreferencesService {
  PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  ThemeMode loadThemeMode() {
    final stored = _prefs.getString(AppConstants.themeModeKey);
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == stored,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setString(AppConstants.themeModeKey, mode.name);
  }

  Set<String> loadFavouriteGameIds() {
    final stored = _prefs.getStringList(AppConstants.favouriteGamesKey);
    return stored == null ? <String>{} : stored.toSet();
  }

  Future<void> saveFavouriteGameIds(Set<String> ids) async {
    await _prefs.setStringList(
      AppConstants.favouriteGamesKey,
      ids.toList(growable: false),
    );
  }
}
