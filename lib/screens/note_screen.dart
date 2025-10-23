import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/notes/notes_bloc.dart';
import '../bloc/notes/notes_event.dart';
import '../models/note_model.dart';

class NoteScreen extends StatelessWidget {
  final Note? note; // Принимаем заметку для редактирования/удаления

  const NoteScreen({super.key, this.note});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController(text: note?.content ?? '');

    return Scaffold(
      appBar: AppBar(
        title: Text(note == null ? 'Новая заметка' : 'Редактировать'),
        actions: [
          if (note != null)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<NotesBloc>().add(DeleteNote(note!));
                Navigator.of(context).pop();
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextField(
          controller: textController,
          autofocus: true,
          maxLines: null,
          expands: true,
          decoration: const InputDecoration(
            hintText: 'Введите текст заметки...',
          ),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final content = textController.text;
          if (content.isNotEmpty) {
            if (note == null) {
              context.read<NotesBloc>().add(AddNote(content));
            }
          }
          Navigator.of(context).pop();
        },
        child: const Icon(Icons.save),
      ),
    );
  }
}