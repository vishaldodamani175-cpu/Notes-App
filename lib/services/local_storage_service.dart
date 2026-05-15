import 'package:hive/hive.dart';
import '../models/note.dart';
import '../models/category.dart';

class LocalStorageService {
  static const String notesBoxName = 'notes';
  static const String categoriesBoxName = 'categories';

  Future<void> init() async {
    if (!Hive.isBoxOpen(notesBoxName)) {
      await Hive.openBox<Map>(notesBoxName);
    }
    if (!Hive.isBoxOpen(categoriesBoxName)) {
      await Hive.openBox<Map>(categoriesBoxName);
    }
  }

  Future<List<Note>> getNotes() async {
    final box = Hive.box<Map>(notesBoxName);
    return box.values.map((map) => Note.fromMap(Map<String, dynamic>.from(map))).toList();
  }

  Future<void> saveNote(Note note) async {
    final box = Hive.box<Map>(notesBoxName);
    await box.put(note.id, note.toMap());
  }

  Future<void> deleteNote(String id) async {
    final box = Hive.box<Map>(notesBoxName);
    await box.delete(id);
  }

  Future<List<Category>> getCategories() async {
    final box = Hive.box<Map>(categoriesBoxName);
    return box.values.map((map) => Category.fromMap(Map<String, dynamic>.from(map))).toList();
  }

  Future<void> saveCategory(Category category) async {
    final box = Hive.box<Map>(categoriesBoxName);
    await box.put(category.id, category.toMap());
  }
}
