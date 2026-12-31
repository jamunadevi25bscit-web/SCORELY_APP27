import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

class UserProfileData {
  const UserProfileData({
    required this.name,
    required this.location,
    required this.bio,
  });

  static const UserProfileData defaultProfile = UserProfileData(
    name: 'Heritage Player',
    location: 'Tamil Nadu, India',
    bio: 'Explorer of traditional Indian games & cultural heritage.',
  );

  final String name;
  final String location;
  final String bio;
}

class QuizStatsData {
  const QuizStatsData({
    required this.attempts,
    required this.bestMarks,
    required this.lastMarks,
    required this.totalMarks,
    required this.bestPercent,
  });

  static const QuizStatsData empty = QuizStatsData(
    attempts: 0,
    bestMarks: 0,
    lastMarks: 0,
    totalMarks: 100,
    bestPercent: 0,
  );

  final int attempts;
  final int bestMarks;
  final int lastMarks;
  final int totalMarks;
  final double bestPercent;
}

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

  UserProfileData loadUserProfile() {
    return UserProfileData(
      name: _prefs.getString(AppConstants.userNameKey) ??
          UserProfileData.defaultProfile.name,
      location: _prefs.getString(AppConstants.userLocationKey) ??
          UserProfileData.defaultProfile.location,
      bio: _prefs.getString(AppConstants.userBioKey) ??
          UserProfileData.defaultProfile.bio,
    );
  }

  Future<void> saveUserProfile(UserProfileData profile) async {
    await _prefs.setString(AppConstants.userNameKey, profile.name);
    await _prefs.setString(AppConstants.userLocationKey, profile.location);
    await _prefs.setString(AppConstants.userBioKey, profile.bio);
  }

  QuizStatsData loadQuizStats() {
    return QuizStatsData(
      attempts: _prefs.getInt(AppConstants.quizAttemptsKey) ?? 0,
      bestMarks: _prefs.getInt(AppConstants.quizBestMarksKey) ?? 0,
      lastMarks: _prefs.getInt(AppConstants.quizLastMarksKey) ?? 0,
      totalMarks: _prefs.getInt(AppConstants.quizTotalMarksKey) ?? 100,
      bestPercent: _prefs.getDouble(AppConstants.quizBestPercentKey) ?? 0,
    );
  }

  Future<void> saveQuizStats(QuizStatsData stats) async {
    await _prefs.setInt(AppConstants.quizAttemptsKey, stats.attempts);
    await _prefs.setInt(AppConstants.quizBestMarksKey, stats.bestMarks);
    await _prefs.setInt(AppConstants.quizLastMarksKey, stats.lastMarks);
    await _prefs.setInt(AppConstants.quizTotalMarksKey, stats.totalMarks);
    await _prefs.setDouble(AppConstants.quizBestPercentKey, stats.bestPercent);
  }
}
