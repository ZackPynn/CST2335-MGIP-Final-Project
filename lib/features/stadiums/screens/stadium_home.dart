import 'package:flutter/material.dart';
import '../../../core/localization/localization_service.dart';
import '../controllers/stadium_controller.dart';
import '../models/stadium.dart';
import '../widgets/stadium_list_tile.dart';
import 'stadium_CRUD.dart';

/// Displays all stadium entries stored in the database.
///
/// This screen provides a scrollable list of stadiums, along with actions
/// for adding new stadiums, viewing details, editing, deleting, and accessing
/// usage instructions. The list automatically refreshes after returning from
/// add or edit operations.
class StadiumHome extends StatefulWidget {
  /// Controller responsible for performing stadium operations.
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
  /// Displays a loading indicator while fetching data. If an error occurs,
  /// a snackbar is shown and the loading indicator is removed.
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
        SnackBar(content: Text(tr("snackbar_failed_save"))),
      );
    }
  }

  /// Navigates to the stadium creation screen.
  ///
  /// After returning, the stadium list is refreshed. If a new stadium was
  /// created, its identifier is shown in a snackbar.
  Future<void> _navigateToAddStadium() async {
    final result = await Navigator.push<int?>(
      context,
      MaterialPageRoute(
        builder: (_) => StadiumCRUD(controller: widget.controller),
      ),
    );

    if (result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Stadium added (id: $result)')),
      );
    }

    await _loadStadiums();
  }

  /// Navigates to the stadium view/edit screen for the selected [stadium].
  ///
  /// After returning, the stadium list is refreshed.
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

  /// Deletes the stadium with the given [id] and refreshes the list.
  Future<void> _deleteStadium(int id) async {
    await widget.controller.deleteStadium(id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(tr("snackbar_deleted"))),
    );

    await _loadStadiums();
  }

  /// Displays a help dialog explaining how to use the stadium manager.
  void _showInstructions() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: Text(
          tr("help_title"),
          style: const TextStyle(
            color: Color(0xFFFF7F27),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          tr("help_message"),
          style: const TextStyle(color: Colors.white),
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

  /// Toggles the active language between American and British English.
  void _toggleLanguage() {
    LocalizationService().toggleLanguage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        title: Text(
          tr("stadiums_title"),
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
            icon: const Icon(Icons.language, color: Color(0xFFFF7F27)),
            onPressed: _toggleLanguage,
          ),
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
          ? Center(
        child: Text(
          tr("no_stadiums_found"),
          style: const TextStyle(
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
