import 'package:flutter_bloc/flutter_bloc.dart';
import 'notes_event.dart';
import 'notes_state.dart';
import '../../models/note_model.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  NotesBloc() : super(NotesInitial()) {
    on<LoadNotes>((event, emit) {
      emit(const NotesLoadSuccess(notes: [], allNotes: []));
    });

    on<AddNote>((event, emit) {
      if (state is NotesLoadSuccess) {
        final currentState = state as NotesLoadSuccess;
        final newNote = Note(content: event.content);
        final updatedNotes = List<Note>.from(currentState.allNotes)..add(newNote);
        emit(NotesLoadSuccess(notes: updatedNotes, allNotes: updatedNotes));
      }
    });

    on<DeleteNote>((event, emit) {
      if (state is NotesLoadSuccess) {
        final currentState = state as NotesLoadSuccess;
        final updatedNotes = currentState.allNotes.where((note) => note.id != event.note.id).toList();
        emit(NotesLoadSuccess(notes: updatedNotes, allNotes: updatedNotes));
      }
    });

    on<SearchNotes>((event, emit) {
      if (state is NotesLoadSuccess) {
        final currentState = state as NotesLoadSuccess;
        if (event.query.isEmpty) {
          emit(NotesLoadSuccess(notes: currentState.allNotes, allNotes: currentState.allNotes));
        } else {
          final filteredNotes = currentState.allNotes
              .where((note) =>
                  note.content.toLowerCase().contains(event.query.toLowerCase()))
              .toList();
          emit(NotesLoadSuccess(notes: filteredNotes, allNotes: currentState.allNotes));
        }
      }
    });
  }
}
