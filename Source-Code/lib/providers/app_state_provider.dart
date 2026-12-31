import 'package:material_ui/material_ui.dart';

import '../services/preferences_service.dart';

class AppStateProvider extends ChangeNotifier {
  AppStateProvider({PreferencesService? preferencesService})
      : _preferencesService = preferencesService,
        _themeMode = preferencesService?.loadThemeMode() ?? ThemeMode.system,
        _favouriteGameIds =
            preferencesService?.loadFavouriteGameIds() ?? <String>{},
        _userProfile = preferencesService?.loadUserProfile() ??
            UserProfileData.defaultProfile,
        _quizStats = preferencesService?.loadQuizStats() ?? QuizStatsData.empty;

  final PreferencesService? _preferencesService;
  ThemeMode _themeMode;
  final Set<String> _favouriteGameIds;
  UserProfileData _userProfile;
  QuizStatsData _quizStats;
  int _selectedIndex = 0;
  String? _focusedScoringGameId;

  ThemeMode get themeMode => _themeMode;
  int get selectedIndex => _selectedIndex;
  String? get focusedScoringGameId => _focusedScoringGameId;
  Set<String> get favouriteGameIds => Set.unmodifiable(_favouriteGameIds);
  UserProfileData get userProfile => _userProfile;
  QuizStatsData get quizStats => _quizStats;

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

  Future<void> updateUserProfile({
    required String name,
    required String location,
    required String bio,
  }) async {
    final next = UserProfileData(
      name: name.trim().isEmpty
          ? UserProfileData.defaultProfile.name
          : name.trim(),
      location: location.trim().isEmpty
          ? UserProfileData.defaultProfile.location
          : location.trim(),
      bio: bio.trim().isEmpty ? UserProfileData.defaultProfile.bio : bio.trim(),
    );
    _userProfile = next;
    notifyListeners();
    await _preferencesService?.saveUserProfile(next);
  }

  Future<void> recordQuizResult({
    required int earnedMarks,
    required int totalMarks,
    required double percentage,
  }) async {
    final next = QuizStatsData(
      attempts: _quizStats.attempts + 1,
      bestMarks:
          earnedMarks > _quizStats.bestMarks ? earnedMarks : _quizStats.bestMarks,
      lastMarks: earnedMarks,
      totalMarks: totalMarks,
      bestPercent: percentage > _quizStats.bestPercent
          ? percentage
          : _quizStats.bestPercent,
    );
    _quizStats = next;
    notifyListeners();
    await _preferencesService?.saveQuizStats(next);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _preferencesService?.saveThemeMode(mode);
  }

  Future<void> resetLocalProgress() async {
    _favouriteGameIds.clear();
    _quizStats = QuizStatsData.empty;
    notifyListeners();
    await _preferencesService?.saveFavouriteGameIds(_favouriteGameIds);
    await _preferencesService?.saveQuizStats(_quizStats);
  }
}
