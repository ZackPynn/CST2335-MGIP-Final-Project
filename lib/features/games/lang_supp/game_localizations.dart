// ignore_for_file: dartdoc_directive

import 'package:flutter/foundation.dart';

/// Represents the supported languages for the Games feature.
///
/// The assignment requires at least one language in addition to American
/// English, so this enum includes both American and British English.
enum GameLang {
  /// American English.
  americanEnglish,

  /// British English.
  britishEnglish,
}

/// A global notifier that stores the currently selected [GameLang].
///
/// All Games screens listen to this notifier so that changing the language
/// immediately updates labels and text throughout the feature.
final ValueNotifier<GameLang> gameLangNotifier =
ValueNotifier<GameLang>(GameLang.americanEnglish);

/// Toggles the active language between American and British English.
///
/// Returns the newly selected language.
GameLang toggleGameLang() {
  final next = gameLangNotifier.value == GameLang.americanEnglish
      ? GameLang.britishEnglish
      : GameLang.americanEnglish;
  gameLangNotifier.value = next;
  return next;
}

/// Provides localized strings for the Games feature.
///
/// This class loads all user‑facing text for the selected [GameLang] and
/// exposes typed getters for readability and compile‑time safety.
class GameStrings {
  /// The language used for all returned strings.
  final GameLang lang;

  /// Creates a new provider for the given [lang].
  const GameStrings(this.lang);

  /// Creates a provider using the globally selected language.
  factory GameStrings.current() => GameStrings(gameLangNotifier.value);

  /// American English dictionary for all Games feature strings.
  static const Map<String, String> _americanEnglish = {
    'games_title': 'Soccer Games',
    'add_game': 'Add Game',
    'edit_game': 'Edit Game',
    'game_details': 'Game Details',
    'date': 'Date',
    'date_hint': 'Date (MM/DD/YYYY)',
    'stadium_id': 'Stadium ID',
    'home_team_id': 'Home Team ID',
    'away_team_id': 'Away Team ID',
    'save_game': 'Save Game',
    'update_game': 'Update Game',
    'delete_game': 'Delete Game',
    'required_field': 'Required field',
    'pick_date': 'Tap to select a date',
    'instructions': 'Instructions',
    'home_instructions':
    'This screen lists every soccer game you have saved.\n'
        'Tap + to add a game. Tap a game to see its details, then update or '
        'delete it. Use the language button to switch to British English.',
    'add_instructions':
    'Enter the date, stadium ID and both team ID numbers, then press Save.\n'
        'All fields are required. Your last saved game is remembered so you '
        'can copy it into the next one.',
    'details_instructions':
    'These are the details of the selected game.\n'
        'Use Update to change them or Delete to remove the game.',
    'game_added': 'Game added',
    'game_updated': 'Game updated',
    'game_deleted': 'Game deleted',
    'select_game': 'Select a game to see its details',
    'no_games': 'No games yet. Tap + to add one.',
    'copy_previous_title': 'Copy previous game?',
    'copy_previous_body':
    'Do you want to reuse the details from the last game you added, or '
        'start with a blank form?',
    'copy': 'Copy previous',
    'start_blank': 'Start blank',
    'delete_confirm_title': 'Delete this game?',
    'delete_confirm_body':
    'This will permanently remove the game from the list and the database.',
    'cancel': 'Cancel',
    'delete': 'Delete',
    'language_changed': 'Language set to American English',
    'vs': 'vs',
  };

  /// British English dictionary for all Games feature strings.
  static const Map<String, String> _britishEnglish = {
    'games_title': 'Football Matches',
    'add_game': 'Add Match',
    'edit_game': 'Edit Match',
    'game_details': 'Match Details',
    'date': 'Date',
    'date_hint': 'Date (DD/MM/YYYY)',
    'stadium_id': 'Stadium ID',
    'home_team_id': 'Home Team ID',
    'away_team_id': 'Away Team ID',
    'save_game': 'Save Match',
    'update_game': 'Update Match',
    'delete_game': 'Delete Match',
    'required_field': 'Required field',
    'pick_date': 'Tap to select a date',
    'instructions': 'Instructions',
    'home_instructions':
    'This screen lists every football match you have saved.\n'
        'Tap + to add a match. Tap a match to see its details, then update '
        'or delete it. Use the language button to switch to American English.',
    'add_instructions':
    'Enter the date, stadium ID and both team ID numbers, then press Save.\n'
        'All fields are required. Your last saved match is remembered so you '
        'can copy it into the next one.',
    'details_instructions':
    'These are the details of the selected match.\n'
        'Use Update to change them or Delete to remove the match.',
    'game_added': 'Match added',
    'game_updated': 'Match updated',
    'game_deleted': 'Match deleted',
    'select_game': 'Select a match to see its details',
    'no_games': 'No matches yet. Tap + to add one.',
    'copy_previous_title': 'Copy previous match?',
    'copy_previous_body':
    'Do you want to reuse the details from the last match you added, or '
        'start with a blank form?',
    'copy': 'Copy previous',
    'start_blank': 'Start blank',
    'delete_confirm_title': 'Delete this match?',
    'delete_confirm_body':
    'This will permanently remove the match from the list and the database.',
    'cancel': 'Cancel',
    'delete': 'Delete',
    'language_changed': 'Language set to British English',
    'vs': 'vs',
  };

  /// Returns the dictionary for the currently selected language.
  Map<String, String> get _dictionary =>
      lang == GameLang.americanEnglish ? _americanEnglish : _britishEnglish;

  /// Returns the localized value for the given [key], or the key itself if
  /// no matching entry exists.
  String _t(String key) => _dictionary[key] ?? key;

  /// Localized title for the games list screen.
  String get gamesTitle => _t('games_title');

  /// Localized label for adding a new game.
  String get addGame => _t('add_game');

  /// Localized label for editing an existing game.
  String get editGame => _t('edit_game');

  /// Localized label for the game details screen.
  String get gameDetails => _t('game_details');

  /// Localized hint text for date entry.
  String get dateHint => _t('date_hint');

  /// Localized label for stadium ID entry.
  String get stadiumId => _t('stadium_id');

  /// Localized label for home team ID entry.
  String get homeTeamId => _t('home_team_id');

  /// Localized label for away team ID entry.
  String get awayTeamId => _t('away_team_id');

  /// Localized label for saving a new game.
  String get saveGame => _t('save_game');

  /// Localized label for updating an existing game.
  String get updateGame => _t('update_game');

  /// Localized label for deleting a game.
  String get deleteGame => _t('delete_game');

  /// Localized message for required fields.
  String get requiredField => _t('required_field');

  /// Localized hint for selecting a date.
  String get pickDate => _t('pick_date');

  /// Localized label for instructions.
  String get instructions => _t('instructions');

  /// Localized instructions for the games list screen.
  String get homeInstructions => _t('home_instructions');

  /// Localized instructions for the add/edit screen.
  String get addInstructions => _t('add_instructions');

  /// Localized instructions for the details screen.
  String get detailsInstructions => _t('details_instructions');

  /// Localized message shown when a game is added.
  String get gameAdded => _t('game_added');

  /// Localized message shown when a game is updated.
  String get gameUpdated => _t('game_updated');

  /// Localized message shown when a game is deleted.
  String get gameDeleted => _t('game_deleted');

  /// Localized prompt for selecting a game.
  String get selectGame => _t('select_game');

  /// Localized message shown when no games exist.
  String get noGames => _t('no_games');

  /// Localized title for the copy‑previous dialog.
  String get copyPreviousTitle => _t('copy_previous_title');

  /// Localized body text for the copy‑previous dialog.
  String get copyPreviousBody => _t('copy_previous_body');

  /// Localized label for copying previous values.
  String get copy => _t('copy');

  /// Localized label for starting with a blank form.
  String get startBlank => _t('start_blank');

  /// Localized title for delete confirmation.
  String get deleteConfirmTitle => _t('delete_confirm_title');

  /// Localized body text for delete confirmation.
  String get deleteConfirmBody => _t('delete_confirm_body');

  /// Localized label for cancel actions.
  String get cancel => _t('cancel');

  /// Localized label for delete actions.
  String get delete => _t('delete');

  /// Localized message shown when the language changes.
  String get languageChanged => _t('language_changed');

  /// Localized separator used between team names.
  String get vs => _t('vs');

  /// Formats an ISO date (`yyyy-MM-dd`) according to the selected language.
  ///
  /// American English uses `MM/DD/YYYY`, while British English uses
  /// `DD/MM/YYYY`. If the input is not a valid ISO date, it is returned
  /// unchanged.
  String formatDate(String isoDate) {
    final parts = isoDate.split('-');
    if (parts.length != 3) return isoDate;
    final year = parts[0];
    final month = parts[1];
    final day = parts[2];
    return lang == GameLang.americanEnglish
        ? '$month/$day/$year'
        : '$day/$month/$year';
  }
}
