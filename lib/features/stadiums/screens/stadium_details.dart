import 'package:flutter/material.dart';
import '../controllers/stadium_controller.dart';
import '../models/stadium.dart';
import 'stadium_CRUD.dart';

class StadiumDetails extends StatelessWidget {
  final Stadium stadium;
  final StadiumController controller;

  const StadiumDetails({
    super.key,
    required this.stadium,
    required this.controller,
  });

  Future<void> _deleteStadium(BuildContext context) async {
    await controller.deleteStadium(stadium.id!);
    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> _editStadium(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StadiumCRUD(
          controller: controller,
          stadium: stadium,
        ),
      ),
    );

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  Widget _buildImage() {
    if (stadium.imagePath != null && stadium.imagePath!.isNotEmpty) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            stadium.imagePath!,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return const Icon(
      Icons.location_city,
      size: 120,
      color: Color(0xFFFF7F27),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        title: Text(
          stadium.name,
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
            icon: const Icon(Icons.edit, color: Color(0xFFFF7F27)),
            onPressed: () => _editStadium(context),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Color(0xFFFF7F27)),
            onPressed: () => _deleteStadium(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Center(child: _buildImage()),
            const SizedBox(height: 24),

            Text(
              stadium.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF7F27),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Location: ${stadium.location}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFFFF7F27),
              ),
            ),
            const SizedBox(height: 12),

            Text(
              'Capacity: ${stadium.capacity}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFFFF7F27),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
