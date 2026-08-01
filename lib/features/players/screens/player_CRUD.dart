import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';
import '../models/player.dart';

/// A screen used for adding a new soccer player or editing an existing one.
///
/// This widget displays a form containing all required player fields.
/// When editing, the form is pre-populated with the existing player's data.
/// When adding, the form starts empty.
///
/// The screen supports:
/// - Form validation
/// - Insert and update operations
/// - Delete confirmation dialog
/// - Snackbar notifications
class PlayerAddEdit extends StatefulWidget {
  /// Controller used to perform database operations for players.
  final PlayerController controller;

  /// Callback triggered after a player is successfully saved or deleted.
  final VoidCallback onSaved;

  /// The player being edited, or `null` if creating a new player.
  final Player? existingPlayer;

  /// Creates a new [PlayerAddEdit] screen.
  const PlayerAddEdit({
    super.key,
    required this.controller,
    required this.onSaved,
    this.existingPlayer,
  });

  @override
  State<PlayerAddEdit> createState() => _PlayerAddEditState();
}

/// State class for [PlayerAddEdit], managing form fields and UI behavior.
class _PlayerAddEditState extends State<PlayerAddEdit> {
  /// Key used to validate the form.
  final _formKey = GlobalKey<FormState>();

  // Text controllers for each input field.
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final teamIdCtrl = TextEditingController();

  /// Whether the screen is currently editing an existing player.
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    isEditing = widget.existingPlayer != null;

    if (isEditing) {
      _loadExistingPlayer();
    } else {
      _clearFields();
    }
  }

  /// Clears all text fields, used when adding a new player.
  void _clearFields() {
    firstNameCtrl.clear();
    lastNameCtrl.clear();
    addressCtrl.clear();
    dobCtrl.clear();
    teamIdCtrl.clear();
  }

  /// Loads the existing player's data into the form fields.
  void _loadExistingPlayer() {
    final p = widget.existingPlayer!;
    firstNameCtrl.text = p.firstName;
    lastNameCtrl.text = p.lastName;
    addressCtrl.text = p.address;
    dobCtrl.text = p.dateOfBirth;
    teamIdCtrl.text = p.teamId;
  }

  /// Validates and saves the player to the database.
  ///
  /// If editing, the player is updated. If adding, a new player is inserted.
  /// Displays a Snackbar to confirm the action and triggers [widget.onSaved].
  Future<void> _savePlayer() async {
    if (!_formKey.currentState!.validate()) return;

    final player = Player(
      id: widget.existingPlayer?.id,
      firstName: firstNameCtrl.text.trim(),
      lastName: lastNameCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      dateOfBirth: dobCtrl.text.trim(),
      teamId: teamIdCtrl.text.trim(),
    );

    if (isEditing) {
      await widget.controller.updatePlayer(player);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Player updated')),
      );
    } else {
      await widget.controller.addPlayer(player);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Player added')),
      );
    }

    widget.onSaved();
    Navigator.pop(context);
  }

  /// Shows a confirmation dialog before deleting the current player.
  ///
  /// If confirmed, the player is deleted and the screen is closed.
  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text('Delete Player', style: TextStyle(color: Colors.orange)),
        content: const Text(
          'Are you sure you want to delete this player?',
          style: TextStyle(color: Colors.orange),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.orange)),
          ),
          TextButton(
            onPressed: () async {
              await widget.controller.deletePlayer(widget.existingPlayer!.id!);
              widget.onSaved();
              Navigator.pop(context); // close dialog
              Navigator.pop(context); // close page
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  /// Builds the UI for the add/edit player screen.
  ///
  /// Includes:
  /// - Themed styling
  /// - Form fields
  /// - Save/Update button
  /// - Delete button (only when editing)
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: Colors.grey[900],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.orange,
        ),

        // Input styling
        inputDecorationTheme: InputDecorationTheme(
          labelStyle: const TextStyle(color: Colors.orange),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.orange),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.orange, width: 2),
          ),
        ),

        // Cursor color
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.orange,
        ),

        // Buttons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 14),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.orange,
          ),
        ),
      ),

      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Edit Player' : 'Add Player'),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  controller: firstNameCtrl,
                  style: const TextStyle(color: Colors.orange),
                  decoration: const InputDecoration(labelText: 'First Name'),
                  validator: (v) => v == null || v.isEmpty ? 'Required field' : null,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: lastNameCtrl,
                  style: const TextStyle(color: Colors.orange),
                  decoration: const InputDecoration(labelText: 'Last Name'),
                  validator: (v) => v == null || v.isEmpty ? 'Required field' : null,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: addressCtrl,
                  style: const TextStyle(color: Colors.orange),
                  decoration: const InputDecoration(labelText: 'Address'),
                  validator: (v) => v == null || v.isEmpty ? 'Required field' : null,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: dobCtrl,
                  style: const TextStyle(color: Colors.orange),
                  decoration: const InputDecoration(labelText: 'Date of Birth'),
                  validator: (v) => v == null || v.isEmpty ? 'Required field' : null,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: teamIdCtrl,
                  style: const TextStyle(color: Colors.orange),
                  decoration: const InputDecoration(labelText: 'Team ID'),
                  validator: (v) => v == null || v.isEmpty ? 'Required field' : null,
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: _savePlayer,
                  child: Text(isEditing ? 'Update Player' : 'Save Player'),
                ),

                if (isEditing)
                  TextButton(
                    onPressed: _confirmDelete,
                    child: const Text(
                      'Delete Player',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
