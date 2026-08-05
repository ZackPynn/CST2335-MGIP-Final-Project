import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../controllers/stadium_controller.dart';
import '../models/stadium.dart';

/// A screen that provides full CRUD (Create, Read, Update, Delete)
/// functionality for managing [Stadium] entries.
///
/// This widget supports three modes:
/// - **Add Mode:** All fields are empty and the user can create a new stadium.
/// - **View Mode:** Stadium details are displayed in read‑only format.
/// - **Edit Mode:** Fields become editable and the user can update or delete.
///
/// Additional features:
/// - Secure storage is used to save the most recently created stadium.
/// - When adding a new stadium, the user is prompted to optionally copy
///   the previous stadium’s details.
/// - Validation ensures all required fields contain valid values.
class StadiumCRUD extends StatefulWidget {
  /// The controller responsible for performing stadium operations.
  final StadiumController controller;

  /// The stadium being viewed or edited.
  ///
  /// If `null`, the screen enters **Add Mode**.
  /// If non‑null, the screen begins in **View Mode**.
  final Stadium? stadium;

  const StadiumCRUD({
    super.key,
    required this.controller,
    this.stadium,
  });

  @override
  State<StadiumCRUD> createState() => _StadiumCRUDState();
}

class _StadiumCRUDState extends State<StadiumCRUD> {
  /// Form key used for validation.
  final _formKey = GlobalKey<FormState>();

  /// Text controllers for all stadium fields.
  late TextEditingController _nameController;
  late TextEditingController _locationController;
  late TextEditingController _capacityController;
  late TextEditingController _imagePathController;
  late TextEditingController _yearBuiltController;

  /// Secure storage instance used to save and load the last stadium.
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  /// Whether the screen is in Add Mode.
  bool get _isAddMode => widget.stadium == null;

  /// Whether the screen is currently in Edit Mode.
  bool _isEditMode = false;

  /// Whether the screen is in View Mode.
  bool get _isViewMode => !_isAddMode && !_isEditMode;

  @override
  void initState() {
    super.initState();

    // Initialize text controllers with existing stadium data (if any).
    _nameController =
        TextEditingController(text: widget.stadium?.name ?? '');
    _locationController =
        TextEditingController(text: widget.stadium?.location ?? '');
    _capacityController =
        TextEditingController(text: widget.stadium?.capacity.toString() ?? '');
    _imagePathController =
        TextEditingController(text: widget.stadium?.imagePath ?? '');
    _yearBuiltController =
        TextEditingController(text: widget.stadium?.yearBuilt.toString() ?? '');

    // In Add Mode, prompt user to copy previous stadium if available.
    if (_isAddMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _promptCopyPreviousStadiumIfAvailable();
      });
    }
  }

  /// Builds a [Stadium] object using the current form field values.
  Stadium _buildStadiumObject() {
    return Stadium(
      id: widget.stadium?.id,
      name: _nameController.text.trim(),
      location: _locationController.text.trim(),
      capacity: int.parse(_capacityController.text.trim()),
      imagePath: _imagePathController.text.trim().isEmpty
          ? null
          : _imagePathController.text.trim(),
      yearBuilt: int.parse(_yearBuiltController.text.trim()),
    );
  }

  /// Saves the provided [stadium] into secure storage as the
  /// "previous stadium" for future copying.
  Future<void> _saveLastStadium(Stadium stadium) async {
    await _secureStorage.write(key: 'lastStadium_name', value: stadium.name);
    await _secureStorage.write(
        key: 'lastStadium_location', value: stadium.location);
    await _secureStorage.write(
        key: 'lastStadium_capacity', value: stadium.capacity.toString());
    await _secureStorage.write(
        key: 'lastStadium_imagePath', value: stadium.imagePath ?? '');
    await _secureStorage.write(
        key: 'lastStadium_yearBuilt', value: stadium.yearBuilt.toString());
  }

  /// Loads the previously saved stadium from secure storage.
  ///
  /// Returns a map of field values, or `null` if no previous stadium exists.
  Future<Map<String, String>?> _loadLastStadium() async {
    final name = await _secureStorage.read(key: 'lastStadium_name');
    final location = await _secureStorage.read(key: 'lastStadium_location');
    final capacity = await _secureStorage.read(key: 'lastStadium_capacity');
    final imagePath = await _secureStorage.read(key: 'lastStadium_imagePath');
    final yearBuilt = await _secureStorage.read(key: 'lastStadium_yearBuilt');

    if (name == null ||
        location == null ||
        capacity == null ||
        yearBuilt == null) {
      return null;
    }

    return {
      'name': name,
      'location': location,
      'capacity': capacity,
      'imagePath': imagePath ?? '',
      'yearBuilt': yearBuilt,
    };
  }

  /// Prompts the user to copy the previous stadium’s details if available.
  ///
  /// If the user chooses to copy, all form fields are prefilled.
  Future<void> _promptCopyPreviousStadiumIfAvailable() async {
    final last = await _loadLastStadium();
    if (last == null) return;
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text(
          'Reuse Previous Stadium?',
          style: TextStyle(
            color: Color(0xFFFF7F27),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          'A previously created stadium was found.\n\n'
              'Do you want to copy its information into this new entry,\n'
              'or start with a blank page?',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            child: const Text(
              'Start Blank',
              style: TextStyle(color: Color(0xFFFF7F27)),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text(
              'Copy Previous',
              style: TextStyle(color: Color(0xFFFF7F27)),
            ),
            onPressed: () {
              _nameController.text = last['name'] ?? '';
              _locationController.text = last['location'] ?? '';
              _capacityController.text = last['capacity'] ?? '';
              _imagePathController.text = last['imagePath'] ?? '';
              _yearBuiltController.text = last['yearBuilt'] ?? '';
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  /// Saves the stadium to the database.
  ///
  /// In Add Mode, a new stadium is inserted.
  /// In Edit Mode, the existing stadium is updated.
  /// The saved stadium is also stored in secure storage.
  Future<void> _saveStadium() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final stadium = _buildStadiumObject();

      if (_isAddMode) {
        await widget.controller.addStadium(stadium);
        await _saveLastStadium(stadium);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Stadium added successfully')),
        );
      } else {
        await widget.controller.updateStadium(stadium);
        await _saveLastStadium(stadium);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Stadium updated successfully')),
        );
      }

      if (mounted) Navigator.pop(context);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to save stadium')),
      );
    }
  }

  /// Deletes the current stadium from the database.
  ///
  /// Only available in Edit/View Mode.
  Future<void> _deleteStadium() async {
    if (widget.stadium == null) return;

    try {
      await widget.controller.deleteStadium(widget.stadium!.id!);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Stadium deleted')),
      );
      if (mounted) Navigator.pop(context);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete stadium')),
      );
    }
  }

  /// Displays a help dialog explaining how to use the Stadium editor.
  void _showInstructions() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text(
          'How to Use Stadium Editor',
          style: TextStyle(
            color: Color(0xFFFF7F27),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          '• Add Mode: Fill all fields and press Add Stadium.\n'
              '• View Mode: Shows stadium details.\n'
              '• Edit Mode: Press the edit icon to modify fields.\n'
              '• Delete: Use the delete icon or delete button.\n'
              '• All fields are required.\n'
              '• When adding, you can copy the previous stadium\'s data.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            child: const Text('OK',
                style: TextStyle(color: Color(0xFFFF7F27))),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  /// Builds a styled text field used throughout the form.
  ///
  /// Includes validation, custom colors, and consistent borders.
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Color(0xFFFF7F27)),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFFFF7F27)),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 2),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFFF7F27), width: 2),
        ),
      ),
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  /// Builds a read‑only text display used in View Mode.
  Widget _buildViewText(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFFF7F27),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = _isAddMode
        ? 'Add Stadium'
        : _isEditMode
        ? 'Edit Stadium'
        : widget.stadium!.name;

    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFFFF7F27),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: const Color(0xFFFF7F27),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline,
                color: Color(0xFFFF7F27)),
            onPressed: _showInstructions,
          ),
          if (_isViewMode)
            IconButton(
              icon: const Icon(Icons.edit,
                  color: Color(0xFFFF7F27)),
              onPressed: () => setState(() => _isEditMode = true),
            ),
          if (_isViewMode)
            IconButton(
              icon: const Icon(Icons.delete,
                  color: Color(0xFFFF7F27)),
              onPressed: _deleteStadium,
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isViewMode
            ? ListView(
          children: [
            _buildViewText('Stadium Name', widget.stadium!.name),
            _buildViewText('Location', widget.stadium!.location),
            _buildViewText(
                'Capacity', widget.stadium!.capacity.toString()),
            _buildViewText(
                'Image Path', widget.stadium!.imagePath ?? ''),
            _buildViewText('Year Built',
                widget.stadium!.yearBuilt.toString()),
          ],
        )
            : Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                controller: _nameController,
                label: 'Stadium Name',
                validator: (v) =>
                v == null || v.isEmpty ? 'Enter a name' : null,
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _locationController,
                label: 'Location',
                validator: (v) =>
                v == null || v.isEmpty ? 'Enter a location' : null,
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _capacityController,
                label: 'Capacity',
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return 'Enter a capacity';
                  }
                  final parsed = int.tryParse(v);
                  if (parsed == null || parsed <= 0) {
                    return 'Enter a valid positive number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _imagePathController,
                label: 'Image Path (optional)',
                validator: (v) => null,
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _yearBuiltController,
                label: 'Year Built',
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return 'Enter the year built';
                  }
                  final parsed = int.tryParse(v);
                  if (parsed == null ||
                      parsed < 1800 ||
                      parsed > 2100) {
                    return 'Enter a valid year';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7F27),
                  foregroundColor: Colors.black,
                  padding:
                  const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _saveStadium,
                child: Text(
                    _isAddMode ? 'Add Stadium' : 'Save Changes'),
              ),

              if (_isEditMode) const SizedBox(height: 12),

              if (_isEditMode)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14),
                  ),
                  onPressed: _deleteStadium,
                  child: const Text('Delete Stadium'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
