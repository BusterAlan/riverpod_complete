import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_complete/models/note.dart';
import 'package:riverpod_complete/riverpod/notes_notifier.dart';

final notesProvider = StateNotifierProvider<NotesNotifier, List<Note>>(
  (ref) => NotesNotifier(),
);
