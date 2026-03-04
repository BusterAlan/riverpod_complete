import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_complete/models/note.dart';

// StateNotifier para manejar la lista de notas
class NotesNotifier extends StateNotifier<List<Note>> {
  NotesNotifier() : super([]);

  void addNote(Note note) {
    state = [...state, note];
  }

  void removeNote(String id) {
    state = state.where((n) => n.id != id).toList();
  }

  void updateNote(Note updated) {
    state = state.map((n) => n.id == updated.id ? updated : n).toList();
  }
}
