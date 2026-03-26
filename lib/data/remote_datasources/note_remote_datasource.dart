import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crud_basic/data/model/note_model.dart';

class NoteRemoteDatasource {
  // get collection of notes
  final CollectionReference<NoteModel> notes = FirebaseFirestore.instance
      .collection('notes')
      .withConverter<NoteModel>(
        fromFirestore: (snapshot, _) => NoteModel.fromFirestore(snapshot),
        toFirestore: (note, _) => note.toFirestore(),
      );

  // CREATES : add a new note
  Future<void> addNote(String note) {
    return notes.add(NoteModel(id: '', note: note, timestamp: DateTime.now()));
  }

  // READ : get notes from database
  Stream<List<NoteModel>> getNotesStream() {
    return notes
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  // UPDATE : update notes given a doc id
  Future<void> updateNote(String docID, String newNote) {
    return notes.doc(docID).update({
      'note': newNote,
      'timestamp': DateTime.now(),
    });
  }

  // DELETE : delete notes given a doc id
  Future<void> deleteNote(String docID) {
    return notes.doc(docID).delete();
  }
}
