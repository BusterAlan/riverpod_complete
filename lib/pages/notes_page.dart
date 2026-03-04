import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_complete/pages/add_note_page.dart';
import 'package:riverpod_complete/riverpod/providers/filtered_notes_provider.dart';

class NotesPage extends ConsumerWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(filteredNotesProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Notas con categorías")),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (_, i) {
          final note = notes[i];
          return ListTile(
            title: Text(note.title),
            subtitle: Text("${note.category} • ${note.content}"),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onPressed(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _onPressed(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (context) => AddNotePage()));
}
