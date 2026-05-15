
import 'package:flutter/material.dart';
import '../models/note.dart';
import '../models/category.dart';
import '../services/local_storage_service.dart';

class NotesProvider extends ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();
  
  List<Note> _notes = [];
  List<Category> _categories = [];
  
  List<Note> get notes => _notes;
  List<Category> get categories => _categories;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  NotesProvider() {
    _init();
  }

  Future<void> _init() async {
    await _storageService.init();
    await fetchNotes();
    await fetchCategories();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchNotes() async {
    _notes = await _storageService.getNotes();
    _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    notifyListeners();
  }

  Future<void> fetchCategories() async {
    _categories = await _storageService.getCategories();
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _storageService.saveNote(note);
    await fetchNotes();
  }

  Future<void> updateNote(Note note) async {
    note.updatedAt = DateTime.now();
    note.isSynced = false;
    await _storageService.saveNote(note);
    await fetchNotes();
  }

  Future<void> deleteNote(String id) async {
    await _storageService.deleteNote(id);
    await fetchNotes();
  }

  Future<void> addCategory(Category category) async {
    await _storageService.saveCategory(category);
    await fetchCategories();
  }
}
