import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/notes_provider.dart';
import 'editor_screen.dart';
import '../models/note.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Note> _searchResults = [];

  void _onSearchChanged(String query, List<Note> allNotes) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
      });
      return;
    }

    final lowerQuery = query.toLowerCase();
    setState(() {
      _searchResults = allNotes.where((note) {
        return note.title.toLowerCase().contains(lowerQuery) ||
               note.contentJson.toLowerCase().contains(lowerQuery); // crude text search in json
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final notesProvider = Provider.of<NotesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search notes...',
            border: InputBorder.none,
          ),
          onChanged: (val) => _onSearchChanged(val, notesProvider.notes),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              _onSearchChanged('', notesProvider.notes);
            },
          )
        ],
      ),
      body: _searchResults.isEmpty && _searchController.text.isNotEmpty
          ? const Center(child: Text('No matching notes found.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final note = _searchResults[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(note.title.isEmpty ? 'Untitled' : note.title),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => EditorScreen(note: note)));
                    },
                  ),
                );
              },
            ),
    );
  }
}
