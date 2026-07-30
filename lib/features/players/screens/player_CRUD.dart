import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../controllers/player_controller.dart';
import '../models/player.dart';

/// Screen for adding or editing a soccer player.
class PlayerAddEdit extends StatefulWidget {
  final PlayerController controller;
  final VoidCallback onSaved;
  final Player? existingPlayer;

  const PlayerAddEdit({
    super.key,
    required this.controller,
    required this.onSaved,
    this.existingPlayer,
  });

  @override
  State<PlayerAddEdit> createState() => _PlayerAddEditState();
}

class _PlayerAddEditState extends State<PlayerAddEdit> {
  final _formKey = GlobalKey<FormState>();
  final _storage = const FlutterSecureStorage();

  // Text controllers
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final teamIdCtrl = TextEditingController();

  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    isEditing = widget.existingPlayer != null;

    if (isEditing) {
      _loadExistingPlayer();
    } else {
      _loadPreviousEntry();
    }
  }

  /// Loads existing player data into the form for editing.
  void _loadExistingPlayer() {
    final p = widget.existingPlayer!;
    firstNameCtrl.text = p.firstName;
    lastNameCtrl.text = p.lastName;
    addressCtrl.text = p.address;
    dobCtrl.text = p.dateOfBirth;
    teamIdCtrl.text = p.teamId;
  }

  /// Loads previously saved form data using encrypted storage.
  Future<void> _loadPreviousEntry() async {
    firstNameCtrl.text = await _storage.read(key: 'player_firstName') ?? '';
    lastNameCtrl.text = await _storage.read(key: 'player_lastName') ?? '';
    addressCtrl.text = await _storage.read(key: 'player_address') ?? '';
    dobCtrl.text = await _storage.read(key: 'player_dob') ?? '';
    teamIdCtrl.text = await _storage.read(key: 'player_teamId') ?? '';
  }

  /// Saves the current form fields into encrypted storage.
  Future<void> _savePreviousEntry() async {
    await _storage.write(key: 'player_firstName', value: firstNameCtrl.text);
    await _storage.write(key: 'player_lastName', value: lastNameCtrl.text);
    await _storage.write(key: 'player_address', value: addressCtrl.text);
    await _storage.write(key: 'player_dob', value: dobCtrl.text);
    await _storage.write(key: 'player_teamId', value: teamIdCtrl.text);
  }

  /// Validates and saves the player to the database.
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
      await _savePreviousEntry();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Player added')),
      );
    }

    widget.onSaved();
    Navigator.pop(context);
  }

  /// Shows a confirmation dialog before deleting a player.
  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Player'),
        content: const Text('Are you sure you want to delete this player?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await widget.controller.deletePlayer(widget.existingPlayer!.id!);
              widget.onSaved();
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Player' : 'Add Player'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const AlertDialog(
                  title: Text('Instructions'),
                  content: Text(
                    'Fill out all fields and press Save.\n'
                        'Use this page to add or update a soccer player.\n'
                        'Your last entry is saved securely for reuse.',
                  ),
                ),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: firstNameCtrl,
                decoration: const InputDecoration(labelText: 'First Name'),
                validator: (v) =>
                v == null || v.isEmpty ? 'Required field' : null,
              ),
              TextFormField(
                controller: lastNameCtrl,
                decoration: const InputDecoration(labelText: 'Last Name'),
                validator: (v) =>
                v == null || v.isEmpty ? 'Required field' : null,
              ),
              TextFormField(
                controller: addressCtrl,
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (v) =>
                v == null || v.isEmpty ? 'Required field' : null,
              ),
              TextFormField(
                controller: dobCtrl,
                decoration: const InputDecoration(labelText: 'Date of Birth'),
                validator: (v) =>
                v == null || v.isEmpty ? 'Required field' : null,
              ),
              TextFormField(
                controller: teamIdCtrl,
                decoration: const InputDecoration(labelText: 'Team ID'),
                validator: (v) =>
                v == null || v.isEmpty ? 'Required field' : null,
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
    );
  }
}
