import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../controllers/game_controller.dart';
import '../lang_supp/game_localizations.dart';
import '../models/game.dart';

/// Screen used to **add a new game** or **edit an existing one**.
///
/// When [existingGame] is `null` the screen is in "add" mode: all fields start
/// empty (or optionally copied from the last game via an [AlertDialog]) and a
/// Save button inserts a new row. When [existingGame] is provided the screen is
/// in "edit" mode: the fields are pre-filled and the button becomes Update, with
/// an extra Delete button.
///
/// The date, stadium ID and both team IDs of the last **added** game are stored
/// with `flutter_secure_storage` (backed by EncryptedSharedPreferences on
/// Android) so they can be reused the next time a game is created.
class GameAddEdit extends StatefulWidget {
  /// The controller used to persist the game.
  final GameController controller;

  /// Called after a successful add, update or delete so the list can refresh.
  final VoidCallback onSaved;

  /// The game being edited, or `null` when adding a new game.
  final Game? existingGame;

  /// Creates the add/edit screen.
  const GameAddEdit({
    super.key,
    required this.controller,
    required this.onSaved,
    this.existingGame,
  });

  @override
  State<GameAddEdit> createState() => _GameAddEditState();
}

class _GameAddEditState extends State<GameAddEdit> {
  final _formKey = GlobalKey<FormState>();
  final _storage = const FlutterSecureStorage();

  // Storage keys for the "copy previous entry" feature.
  static const _kDate = 'game_date';
  static const _kStadiumId = 'game_stadiumId';
  static const _kHomeTeamId = 'game_homeTeamId';
  static const _kAwayTeamId = 'game_awayTeamId';

  final _dateCtrl = TextEditingController();
  final _stadiumIdCtrl = TextEditingController();
  final _homeTeamIdCtrl = TextEditingController();
  final _awayTeamIdCtrl = TextEditingController();

  /// The canonical picked date. The visible [_dateCtrl] only holds a formatted
  /// copy of this value for display.
  DateTime? _selectedDate;

  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    // Re-format the visible date and re-label the form when the language toggles.
    gameLangNotifier.addListener(_onLangChanged);

    _isEditing = widget.existingGame != null;
    if (_isEditing) {
      _loadExistingGame();
    } else {
      _maybeOfferCopyPrevious();
    }
  }

  @override
  void dispose() {
    gameLangNotifier.removeListener(_onLangChanged);
    _dateCtrl.dispose();
    _stadiumIdCtrl.dispose();
    _homeTeamIdCtrl.dispose();
    _awayTeamIdCtrl.dispose();
    super.dispose();
  }

  /// Rebuilds the screen (new labels) and reformats the date when the language
  /// changes.
  void _onLangChanged() {
    if (!mounted) return;
    setState(() {
      if (_selectedDate != null) {
        _dateCtrl.text = GameStrings.current().formatDate(_isoOf(_selectedDate!));
      }
    });
  }

  /// Converts a [DateTime] to an ISO `yyyy-MM-dd` string for storage.
  String _isoOf(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  /// Fills the form from the game being edited.
  void _loadExistingGame() {
    final g = widget.existingGame!;
    _selectedDate = DateTime.tryParse(g.date);
    _dateCtrl.text = GameStrings.current().formatDate(g.date);
    _stadiumIdCtrl.text = g.stadiumId;
    _homeTeamIdCtrl.text = g.homeTeamId;
    _awayTeamIdCtrl.text = g.awayTeamId;
  }

  /// If a previously added game was saved, asks the user whether to copy it.
  Future<void> _maybeOfferCopyPrevious() async {
    final savedDate = await _storage.read(key: _kDate);
    final hasPrevious = savedDate != null && savedDate.isNotEmpty;
    if (!hasPrevious || !mounted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _offerCopyDialog();
    });
  }

  /// Shows the "copy previous entry or start blank" [AlertDialog].
  Future<void> _offerCopyDialog() async {
    final s = GameStrings.current();
    final shouldCopy = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.copyPreviousTitle),
        content: Text(s.copyPreviousBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(s.startBlank),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(s.copy),
          ),
        ],
      ),
    );
    if (shouldCopy == true) {
      await _loadPreviousEntry();
    }
  }

  /// Loads the last added game's fields from encrypted storage into the form.
  Future<void> _loadPreviousEntry() async {
    final iso = await _storage.read(key: _kDate) ?? '';
    final stadiumId = await _storage.read(key: _kStadiumId) ?? '';
    final homeTeamId = await _storage.read(key: _kHomeTeamId) ?? '';
    final awayTeamId = await _storage.read(key: _kAwayTeamId) ?? '';
    if (!mounted) return;
    setState(() {
      _selectedDate = DateTime.tryParse(iso);
      _dateCtrl.text = iso.isEmpty ? '' : GameStrings.current().formatDate(iso);
      _stadiumIdCtrl.text = stadiumId;
      _homeTeamIdCtrl.text = homeTeamId;
      _awayTeamIdCtrl.text = awayTeamId;
    });
  }

  /// Persists the current fields as the "previous entry" for next time.
  Future<void> _savePreviousEntry(Game game) async {
    await _storage.write(key: _kDate, value: game.date);
    await _storage.write(key: _kStadiumId, value: game.stadiumId);
    await _storage.write(key: _kHomeTeamId, value: game.homeTeamId);
    await _storage.write(key: _kAwayTeamId, value: game.awayTeamId);
  }

  /// Opens a date picker and stores the chosen date.
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _selectedDate = picked;
      _dateCtrl.text = GameStrings.current().formatDate(_isoOf(picked));
    });
  }

  /// Validates the form and inserts or updates the game.
  Future<void> _saveGame() async {
    final s = GameStrings.current();
    if (!_formKey.currentState!.validate()) return;

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final game = Game(
      id: widget.existingGame?.id,
      date: _isoOf(_selectedDate!),
      stadiumId: _stadiumIdCtrl.text.trim(),
      homeTeamId: _homeTeamIdCtrl.text.trim(),
      awayTeamId: _awayTeamIdCtrl.text.trim(),
    );

    if (_isEditing) {
      await widget.controller.updateGame(game);
    } else {
      await widget.controller.addGame(game);
      await _savePreviousEntry(game);
    }

    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(content: Text(_isEditing ? s.gameUpdated : s.gameAdded)),
    );
    widget.onSaved();
    navigator.pop();
  }

  /// Confirms and deletes the game currently being edited.
  Future<void> _confirmDelete() async {
    final s = GameStrings.current();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.deleteConfirmTitle),
        content: Text(s.deleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(s.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(s.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await widget.controller.deleteGame(widget.existingGame!.id!);
    if (!mounted) return;
    widget.onSaved();
    messenger.showSnackBar(SnackBar(content: Text(s.gameDeleted)));
    navigator.pop();
  }

  /// Shows the ActionBar instructions dialog for this screen.
  void _showInstructions() {
    final s = GameStrings.current();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.instructions),
        content: Text(s.addInstructions),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(MaterialLocalizations.of(context).okButtonLabel),
          ),
        ],
      ),
    );
  }

  /// Standard "required, non-empty" validator used by every field.
  String? _requiredValidator(String? value, GameStrings s) {
    return (value == null || value.trim().isEmpty) ? s.requiredField : null;
  }

  @override
  Widget build(BuildContext context) {
    final s = GameStrings.current();
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? s.editGame : s.addGame),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: s.instructions,
            icon: const Icon(Icons.info_outline),
            onPressed: _showInstructions,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Date field: read-only, tapping it opens the date picker.
              TextFormField(
                controller: _dateCtrl,
                readOnly: true,
                onTap: _pickDate,
                decoration: InputDecoration(
                  labelText: s.dateHint,
                  hintText: s.pickDate,
                  prefixIcon: const Icon(Icons.calendar_today),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => _requiredValidator(v, s),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stadiumIdCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: s.stadiumId,
                  prefixIcon: const Icon(Icons.location_city),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => _requiredValidator(v, s),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _homeTeamIdCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: s.homeTeamId,
                  prefixIcon: const Icon(Icons.home),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => _requiredValidator(v, s),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _awayTeamIdCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: s.awayTeamId,
                  prefixIcon: const Icon(Icons.flight_takeoff),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => _requiredValidator(v, s),
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: _saveGame,
                icon: Icon(_isEditing ? Icons.save : Icons.add),
                label: Text(_isEditing ? s.updateGame : s.saveGame),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              if (_isEditing) ...[
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: _confirmDelete,
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: Text(
                    s.deleteGame,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
