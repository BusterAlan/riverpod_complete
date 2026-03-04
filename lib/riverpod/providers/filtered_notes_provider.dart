import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_complete/models/note.dart';
import 'package:riverpod_complete/riverpod/providers/notes_provider.dart';
import 'package:riverpod_complete/riverpod/providers/selected_category_provider.dart';

final filteredNotesProvider = Provider<List<Note>>((ref) {
  final notes = ref.watch(notesProvider);
  final category = ref.watch(selectedCategoryProvider);
  if (category == null) return notes;
  return notes.where((n) => n.category == category).toList();
});
