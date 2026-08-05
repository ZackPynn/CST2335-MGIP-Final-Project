import 'package:flutter/material.dart';
import '../controllers/stadium_controller.dart';
import '../models/stadium.dart';

/// Stadium CRUD screen supporting Add, Edit, and View modes.
///
/// - Add Mode: empty fields, “Add Stadium” button.
/// - Edit Mode: fields editable, “Save Changes” + “Delete” buttons.
/// - View Mode: fields shown as plain text, edit/delete icons in AppBar.
class StadiumCRUD extends StatefulWidget {
  final StadiumController controller;

  /// If [stadium] is null → Add Mode.
  /// If [stadium] is not null → View Mode (initially).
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
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _locationController;
  late TextEditingController _capacityController;
  late TextEditingController _imagePathController;
  late TextEditingController _yearBuiltController;

  /// Mode flags
  bool get _isAddMode => widget.stadium == null;
  bool _isEditMode = false; // toggled when user presses Edit
  bool get _isViewMode => !_isAddMode && !_isEditMode;

  @override
  void initState() {
    super.initState();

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
  }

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

  Future<void> _saveStadium() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final stadium = _buildStadiumObject();

      if (_isAddMode) {
        await widget.controller.addStadium(stadium);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Stadium added successfully')),
        );
      } else {
        await widget.controller.updateStadium(stadium);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Stadium updated successfully')),
        );
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to save stadium')),
      );
    }
  }

  Future<void> _deleteStadium() async {
    if (widget.stadium == null) return;

    try {
      await widget.controller.deleteStadium(widget.stadium!.id!);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Stadium deleted')),
      );

      if (mounted) Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete stadium')),
      );
    }
  }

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
              '• All fields are required, including Year Built.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            child: const Text('OK', style: TextStyle(color: Color(0xFFFF7F27))),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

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
            icon: const Icon(Icons.help_outline, color: Color(0xFFFF7F27)),
            onPressed: _showInstructions,
          ),
          if (_isViewMode)
            IconButton(
              icon: const Icon(Icons.edit, color: Color(0xFFFF7F27)),
              onPressed: () => setState(() => _isEditMode = true),
            ),
          if (_isViewMode)
            IconButton(
              icon: const Icon(Icons.delete, color: Color(0xFFFF7F27)),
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
            _buildViewText('Capacity', widget.stadium!.capacity.toString()),
            _buildViewText('Image Path', widget.stadium!.imagePath ?? ''),
            _buildViewText('Year Built', widget.stadium!.yearBuilt.toString()),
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
                  if (v == null || v.isEmpty) return 'Enter a capacity';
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
                validator: (v) => null, // optional again
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _yearBuiltController,
                label: 'Year Built',
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Enter the year built';
                  final parsed = int.tryParse(v);
                  if (parsed == null || parsed < 1800 || parsed > 2100) {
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
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _saveStadium,
                child: Text(_isAddMode ? 'Add Stadium' : 'Save Changes'),
              ),

              if (_isEditMode)
                const SizedBox(height: 12),

              if (_isEditMode)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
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
