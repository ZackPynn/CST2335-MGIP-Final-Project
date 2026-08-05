import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A global localization service that loads JSON language files
/// from any feature folder and exposes a simple `tr(key)` function.
///
/// This service supports:
/// - American English (default)
/// - British English
/// - Secure storage for remembering the selected language
/// - Automatic UI refresh using ChangeNotifier
///
/// Each feature (players, stadiums, teams, games) keeps its own
/// `lang_supp/en_US.json` and `lang_supp/en_GB.json` files.
///
/// The service loads ALL JSON files from ALL features and merges them
/// into a single in‑memory map.
class LocalizationService extends ChangeNotifier {
  static final LocalizationService _instance = LocalizationService._internal();
  factory LocalizationService() => _instance;

  LocalizationService._internal();

  /// Secure storage for remembering the selected language.
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// The currently selected language code.
  String _currentLang = "en_US";

  /// All loaded key/value pairs from all JSON files.
  final Map<String, dynamic> _localizedValues = {};

  /// Returns the current language code.
  String get currentLang => _currentLang;

  /// Loads the saved language from secure storage and then loads all JSON files.
  Future<void> init() async {
    _currentLang = await _storage.read(key: "app_language") ?? "en_US";
    await _loadAllFeatureJson();
    notifyListeners();
  }

  /// Toggles between American and British English.
  Future<void> toggleLanguage() async {
    _currentLang = _currentLang == "en_US" ? "en_GB" : "en_US";
    await _storage.write(key: "app_language", value: _currentLang);
    await _loadAllFeatureJson();
    notifyListeners();
  }

  /// Loads JSON files from all feature folders.
  ///
  /// You can add more features here as your project grows.
  Future<void> _loadAllFeatureJson() async {
    _localizedValues.clear();

    final featurePaths = [
      "lib/features/players/lang_supp",
      "lib/features/stadiums/lang_supp",
      "lib/features/teams/lang_supp",
      "lib/features/games/lang_supp",
    ];

    for (final path in featurePaths) {
      try {
        final jsonString =
        await rootBundle.loadString("$path/$_currentLang.json");
        final Map<String, dynamic> jsonMap = json.decode(jsonString);
        _localizedValues.addAll(jsonMap);
      } catch (_) {
        // Ignore missing files — not all features may exist yet.
      }
    }
  }

  /// Returns the localized string for the given key.
  ///
  /// If the key does not exist, the key itself is returned.
  String tr(String key) {
    return _localizedValues[key] ?? key;
  }
}

/// A global helper function so you can simply call:
/// `tr("stadium_name")` anywhere in your UI.
String tr(String key) => LocalizationService().tr(key);
