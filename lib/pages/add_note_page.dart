import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_complete/models/note.dart';
import 'package:riverpod_complete/riverpod/providers/notes_provider.dart';

class AddNotePage extends ConsumerStatefulWidget {
  const AddNotePage({super.key});

  @override
  ConsumerState<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends ConsumerState<AddNotePage> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Nueva Nota")),
    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            decoration: InputDecoration(labelText: "Título"),
          ),
          TextField(
            controller: _contentController,
            decoration: InputDecoration(labelText: "Contenido"),
            maxLines: 3,
          ),
          DropdownButton<String>(
            value: _selectedCategory,
            hint: Text("Selecciona categoría"),
            items: ["Trabajo", "Personal", "Ideas"]
                .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                .toList(),
            onChanged: _onDropdownChanged,
          ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: _onPressed, child: Text("Guardar")),
        ],
      ),
    ),
  );

  void _onDropdownChanged(String? value) {
    setState(() {
      _selectedCategory = value;
    });
  }

  void _onPressed() {
    if (_titleController.text.isNotEmpty &&
        _contentController.text.isNotEmpty &&
        _selectedCategory != null) {
      final newNote = Note(
        id: DateTime.now().toString(),
        title: _titleController.text,
        content: _contentController.text,
        category: _selectedCategory!,
      );
      ref.read(notesProvider.notifier).addNote(newNote);
      Navigator.pop(context);
    }
  }
}
