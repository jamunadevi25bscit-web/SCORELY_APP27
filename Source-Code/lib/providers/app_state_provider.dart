import 'package:material_ui/material_ui.dart';

import '../services/preferences_service.dart';

class AppStateProvider extends ChangeNotifier {
  AppStateProvider({PreferencesService? preferencesService})
      : _preferencesService = preferencesService,
        _themeMode = preferencesService?.loadThemeMode() ?? ThemeMode.system;

  final PreferencesService? _preferencesService;
  ThemeMode _themeMode;
  int _selectedIndex = 0;
  String? _focusedScoringGameId;

  ThemeMode get themeMode => _themeMode;
  int get selectedIndex => _selectedIndex;
  String? get focusedScoringGameId => _focusedScoringGameId;

  void setSelectedIndex(int index) {
    if (index == _selectedIndex) return;
    _selectedIndex = index;
    notifyListeners();
  }

  void openScoringForGame(String gameId) {
    _focusedScoringGameId = gameId;
    _selectedIndex = 2;
    notifyListeners();
  }

  void clearFocusedScoringGame() {
    if (_focusedScoringGameId == null) return;
    _focusedScoringGameId = null;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _preferencesService?.saveThemeMode(mode);
  }
}
