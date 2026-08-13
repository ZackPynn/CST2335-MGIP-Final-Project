import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A global localization manager that loads language JSON files from all
/// feature modules and exposes a unified translation function.
///
/// This service supports multiple English variants and remembers the user's
/// selected language using encrypted storage. It notifies listeners whenever
/// the language changes so the UI can update automatically.
class LocalizationService extends ChangeNotifier {
  static final LocalizationService _instance = LocalizationService._internal();

  /// Returns the singleton instance of the localization service.
  factory LocalizationService() => _instance;

  LocalizationService._internal();

  /// Secure storage used to persist the selected language across launches.
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// The currently active language code (e.g., `"en_US"` or `"en_GB"`).
  String _currentLang = "en_US";

  /// A merged map containing all loaded translation key/value pairs.
  final Map<String, dynamic> _localizedValues = {};

  /// Returns the language code currently in use.
  String get currentLang => _currentLang;

  /// Initializes the localization system by loading the saved language
  /// preference and then loading all available translation files.
  Future<void> init() async {
    _currentLang = await _storage.read(key: "app_language") ?? "en_US";
    await _loadAllFeatureJson();
    notifyListeners();
  }

  /// Switches between American and British English, saves the new language
  /// preference, reloads all translation files, and refreshes the UI.
  Future<void> toggleLanguage() async {
    _currentLang = _currentLang == "en_US" ? "en_GB" : "en_US";
    await _storage.write(key: "app_language", value: _currentLang);
    await _loadAllFeatureJson();
    notifyListeners();
  }

  /// Loads translation JSON files from all feature modules and merges them
  /// into a single in‑memory map. Missing files are ignored safely.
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
        // Missing files are ignored intentionally.
      }
    }
  }

  /// Returns the localized string for the given [key]. If the key does not
  /// exist in the loaded translation map, the key itself is returned.
  String tr(String key) {
    return _localizedValues[key] ?? key;
  }
}

/// A global helper function that forwards translation requests to the
/// [LocalizationService] singleton.
String tr(String key) => LocalizationService().tr(key);
