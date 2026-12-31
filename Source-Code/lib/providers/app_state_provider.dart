import 'package:material_ui/material_ui.dart';

import '../services/preferences_service.dart';

class AppStateProvider extends ChangeNotifier {
  AppStateProvider({PreferencesService? preferencesService})
      : _preferencesService = preferencesService,
        _themeMode = preferencesService?.loadThemeMode() ?? ThemeMode.system;

  final PreferencesService? _preferencesService;
  ThemeMode _themeMode;
  int _selectedIndex = 0;

  ThemeMode get themeMode => _themeMode;
  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    if (index == _selectedIndex) return;
    _selectedIndex = index;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _preferencesService?.saveThemeMode(mode);
  }
}
