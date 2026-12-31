import 'package:material_ui/material_ui.dart';

import '../services/preferences_service.dart';

class AppStateProvider extends ChangeNotifier {
  AppStateProvider({PreferencesService? preferencesService})
      : _preferencesService = preferencesService,
        _themeMode = preferencesService?.loadThemeMode() ?? ThemeMode.system,
        _favouriteGameIds =
            preferencesService?.loadFavouriteGameIds() ?? <String>{};

  final PreferencesService? _preferencesService;
  ThemeMode _themeMode;
  final Set<String> _favouriteGameIds;
  int _selectedIndex = 0;
  String? _focusedScoringGameId;

  ThemeMode get themeMode => _themeMode;
  int get selectedIndex => _selectedIndex;
  String? get focusedScoringGameId => _focusedScoringGameId;
  Set<String> get favouriteGameIds => Set.unmodifiable(_favouriteGameIds);

  bool isFavourite(String gameId) => _favouriteGameIds.contains(gameId);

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

  Future<void> toggleFavourite(String gameId) async {
    if (!_favouriteGameIds.remove(gameId)) {
      _favouriteGameIds.add(gameId);
    }
    notifyListeners();
    await _preferencesService?.saveFavouriteGameIds(_favouriteGameIds);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _preferencesService?.saveThemeMode(mode);
  }
}
