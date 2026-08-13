import 'package:flutter/foundation.dart';

/// The languages the Games feature can display.
///
/// The assignment requires at least one language besides American English, so
/// this feature also supports British English (for example "Soccer" becomes
/// "Football" and dates are shown as DD/MM/YYYY instead of MM/DD/YYYY).
enum GameLang {
  /// American English (the default).
  americanEnglish,

  /// British English.
  britishEnglish,
}

/// A globally shared, listenable holder for the currently selected [GameLang].
///
/// Every Games screen listens to this notifier, so toggling the language from
/// the list screen instantly re-labels the details and add/edit screens too.
final ValueNotifier<GameLang> gameLangNotifier =
    ValueNotifier<GameLang>(GameLang.americanEnglish);

/// Switches [gameLangNotifier] to the other supported language and returns the
/// language that is now active.
GameLang toggleGameLang() {
  final next = gameLangNotifier.value == GameLang.americanEnglish
      ? GameLang.britishEnglish
      : GameLang.americanEnglish;
  gameLangNotifier.value = next;
  return next;
}

/// Provides every user-facing string for the Games feature in the language
/// given by [lang]. The two dictionaries below are the single source of truth
/// and are kept in sync with the `en_US.json` / `en_GB.json` files in this
/// folder.
class GameStrings {
  /// The language these strings are rendered in.
  final GameLang lang;

  /// Creates a string provider for [lang].
  const GameStrings(this.lang);

  /// Convenience constructor that reads the current global language.
  factory GameStrings.current() => GameStrings(gameLangNotifier.value);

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

  Map<String, String> get _dictionary =>
      lang == GameLang.americanEnglish ? _americanEnglish : _britishEnglish;

  /// Looks up the translated value for [key], falling back to the key itself if
  /// it is somehow missing (which never happens for the keys used in the app).
  String _t(String key) => _dictionary[key] ?? key;

  // Named getters keep the screen code readable and let the compiler catch typos.
  String get gamesTitle => _t('games_title');
  String get addGame => _t('add_game');
  String get editGame => _t('edit_game');
  String get gameDetails => _t('game_details');
  String get dateHint => _t('date_hint');
  String get stadiumId => _t('stadium_id');
  String get homeTeamId => _t('home_team_id');
  String get awayTeamId => _t('away_team_id');
  String get saveGame => _t('save_game');
  String get updateGame => _t('update_game');
  String get deleteGame => _t('delete_game');
  String get requiredField => _t('required_field');
  String get pickDate => _t('pick_date');
  String get instructions => _t('instructions');
  String get homeInstructions => _t('home_instructions');
  String get addInstructions => _t('add_instructions');
  String get detailsInstructions => _t('details_instructions');
  String get gameAdded => _t('game_added');
  String get gameUpdated => _t('game_updated');
  String get gameDeleted => _t('game_deleted');
  String get selectGame => _t('select_game');
  String get noGames => _t('no_games');
  String get copyPreviousTitle => _t('copy_previous_title');
  String get copyPreviousBody => _t('copy_previous_body');
  String get copy => _t('copy');
  String get startBlank => _t('start_blank');
  String get deleteConfirmTitle => _t('delete_confirm_title');
  String get deleteConfirmBody => _t('delete_confirm_body');
  String get cancel => _t('cancel');
  String get delete => _t('delete');
  String get languageChanged => _t('language_changed');
  String get vs => _t('vs');

  /// Formats an ISO date string (`yyyy-MM-dd`) for display in the current
  /// language: `MM/DD/YYYY` for American English and `DD/MM/YYYY` for British
  /// English. Returns the input unchanged if it is not a valid ISO date.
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
