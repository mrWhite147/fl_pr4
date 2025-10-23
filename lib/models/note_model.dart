import 'package:equatable/equatable.dart';

class Note extends Equatable {
  final String id;
  final String content;

  Note({String? id, required this.content}) : id = id ?? DateTime.now().toIso8601String();

  @override
  List<Object> get props => [id, content];
}