// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String id;
  final String note;
  final DateTime? timestamp;

  NoteModel({required this.id, required this.note, this.timestamp});

  NoteModel copyWith({String? id, String? note, DateTime? timestamp}) {
    return NoteModel(
      id: id ?? this.id,
      note: note ?? this.note,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'note': note,
      'timestamp': timestamp != null
          ? Timestamp.fromDate(timestamp!)
          : FieldValue.serverTimestamp(),
    };
  }

  factory NoteModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data()!;
    return NoteModel(
      id: snapshot.id,
      note: data['note'] ?? '',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate(),
    );
  }
}
