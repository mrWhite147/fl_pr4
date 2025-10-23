import 'package:equatable/equatable.dart';
import '../../models/note_model.dart';

abstract class NotesState extends Equatable {
  const NotesState();

  @override
  List<Object> get props => [];
}

class NotesInitial extends NotesState {}

class NotesLoadSuccess extends NotesState {
  final List<Note> notes;
  final List<Note> allNotes; // Для восстановления после поиска

  const NotesLoadSuccess({this.notes = const [], this.allNotes = const []});

  @override
  List<Object> get props => [notes, allNotes];
}