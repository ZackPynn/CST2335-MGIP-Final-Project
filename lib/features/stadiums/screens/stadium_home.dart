import 'package:flutter/material.dart';
import '../controllers/stadium_controller.dart';
import '../models/stadium.dart';
import '../widgets/stadium_list_tile.dart';
import 'stadium_CRUD.dart';

/// The main screen for managing all stadium entries.
///
/// This page displays a scrollable list of all stadiums stored in the
/// database. Users can:
/// - Add a new stadium using the floating action button.
/// - Tap a stadium to view or edit its details.
/// - Delete a stadium directly from the list.
/// - Access usage instructions via the help icon.
///
/// The screen automatically reloads stadium data whenever returning
/// from an add/edit operation, ensuring the list stays up‑to‑date.
class StadiumHome extends StatefulWidget {
  /// Controller responsible for performing all stadium operations.
  final StadiumController controller;

  const StadiumHome({super.key, required this.controller});

  @override
  State<StadiumHome> createState() => _StadiumHomeState();
}

class _StadiumHomeState extends State<StadiumHome> {
  /// The list of stadiums currently loaded from the database.
  List<Stadium> _stadiums = [];

  /// Whether the screen is currently loading stadium data.
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStadiums();
  }

  /// Loads all stadiums from the database and updates the UI.
  ///
  /// Displays a loading spinner while fetching data. If an error occurs,
  /// a snackbar is shown and the spinner is removed.
  Future<void> _loadStadiums() async {
    setState(() => _isLoading = true);

    try {
      final stadiums = await widget.controller.getAllStadiums();
      setState(() {
        _stadiums = stadiums;
        _isLoading = false;
      });
    } catch (_) {
      setState(() => _isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to load stadiums'),
        ),
      );
    }
  }

  /// Navigates to the StadiumCRUD screen in Add Mode.
  ///
  /// After returning, the stadium list is reloaded to reflect changes.
  Future<void> _navigateToAddStadium() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StadiumCRUD(
          controller: widget.controller,
        ),
      ),
    );

    await _loadStadiums();
  }

  /// Navigates to the StadiumCRUD screen in View/Edit Mode for the
  /// selected [stadium].
  ///
  /// After returning, the stadium list is reloaded.
  Future<void> _navigateToView(Stadium stadium) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StadiumCRUD(
          controller: widget.controller,
          stadium: stadium,
        ),
      ),
    );

    await _loadStadiums();
  }

  /// Deletes the stadium with the given [id] and reloads the list.
  Future<void> _deleteStadium(int id) async {
    await widget.controller.deleteStadium(id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Stadium deleted')),
    );

    await _loadStadiums();
  }

  /// Displays a help dialog explaining how to use the Stadium Manager.
  void _showInstructions() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text(
          'How to Use Stadium Manager',
          style: TextStyle(
            color: Color(0xFFFF7F27),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          '• Tap the + button to add a new stadium.\n'
              '• Tap any stadium in the list to view its details.\n'
              '• From the view screen, you can edit or delete the stadium.\n'
              '• All stadiums are saved to the database and reload automatically.\n'
              '• Use the delete icon in the list to remove a stadium quickly.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFFFF7F27)),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        title: const Text(
          'Stadiums',
          style: TextStyle(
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
        ],
      ),

      body: _isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Color(0xFFFF7F27)),
      )
          : _stadiums.isEmpty
          ? const Center(
        child: Text(
          'No stadiums found.',
          style: TextStyle(
            fontSize: 18,
            color: Color(0xFFFF7F27),
          ),
        ),
      )
          : ListView.builder(
        itemCount: _stadiums.length,
        itemBuilder: (context, index) {
          final stadium = _stadiums[index];
          return StadiumListTile(
            stadium: stadium,
            onTap: () => _navigateToView(stadium),
            onDelete: () => _deleteStadium(stadium.id!),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF7F27),
        foregroundColor: Colors.black,
        onPressed: _navigateToAddStadium,
        child: const Icon(Icons.add),
      ),
    );
  }
}
