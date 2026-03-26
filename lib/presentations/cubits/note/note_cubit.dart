import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:crud_basic/data/model/note_model.dart';
import 'package:crud_basic/data/remote_datasources/note_remote_datasource.dart';
import 'package:equatable/equatable.dart';

part 'note_state.dart';

class NoteCubit extends Cubit<NoteState> {
  final NoteRemoteDatasource _note;
  StreamSubscription? _noteSubscription;
  NoteCubit(this._note) : super(const NoteState()) {
    getNote();
  }

  void getNote() {
    emit(state.copyWith(status: NoteStatus.loading));

    _noteSubscription?.cancel();

    _noteSubscription = _note.getNotesStream().listen(
      (noteList) {
        emit(state.copyWith(notes: noteList, status: NoteStatus.success));
      },
      onError: (e) {
        emit(
          state.copyWith(status: NoteStatus.error, errorMessage: e.toString()),
        );
      },
    );
  }

  Future<void> addNote(String note) async {
    emit(state.copyWith(status: NoteStatus.loading));

    try {
      await _note.addNote(note);

      emit(state.copyWith(status: NoteStatus.success));
    } catch (e) {
      emit(
        state.copyWith(status: NoteStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> updateNote(String docID, String newNote) async {
    try {
      await _note.updateNote(docID, newNote);
    } catch (e) {
      emit(
        state.copyWith(errorMessage: e.toString(), status: NoteStatus.error),
      );
    }
  }

  Future<void> deleteNote(String docID) async {
    try {
      await _note.deleteNote(docID);
    } catch (e) {
      emit(
        state.copyWith(errorMessage: e.toString(), status: NoteStatus.error),
      );
    }
  }

  @override
  Future<void> close() {
    _noteSubscription?.cancel();
    return super.close();
  }
}
