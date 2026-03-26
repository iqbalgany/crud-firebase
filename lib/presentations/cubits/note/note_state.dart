// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'note_cubit.dart';

enum NoteStatus { initial, loading, success, error }

class NoteState extends Equatable {
  final NoteStatus status;
  final List<NoteModel>? notes;
  final String errorMessage;
  const NoteState({
    this.status = NoteStatus.initial,
    this.notes = const [],
    this.errorMessage = '',
  });

  @override
  List<Object?> get props => [errorMessage, status, notes];

  NoteState copyWith({
    NoteStatus? status,
    List<NoteModel>? notes,
    String? errorMessage,
  }) {
    return NoteState(
      status: status ?? this.status,
      notes: notes ?? this.notes,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
