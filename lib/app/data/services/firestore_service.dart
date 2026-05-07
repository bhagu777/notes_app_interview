import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/note_model.dart';
import 'auth_service.dart';

class FirestoreService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthService _authService = Get.find<AuthService>();

  CollectionReference get _notesCollection => _firestore.collection('notes');

  Stream<List<NoteModel>> getNotes() {
    final uid = _authService.user?.uid;
    if (uid == null) return Stream.value([]);

    // We enable includeMetadataChanges: true to get updates even when offline
    return _notesCollection
        .where('user_id', isEqualTo: uid)
        .snapshots(includeMetadataChanges: true)
        .map((snapshot) {
      final notes = snapshot.docs.map((doc) => NoteModel.fromFirestore(doc)).toList();
      // Sort client-side to avoid complex index requirement
      notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return notes;
    });
  }

  Future<void> addNote(String title, String content) async {
    final uid = _authService.user?.uid;
    if (uid == null) throw Exception("User not authenticated");

    final note = NoteModel(
      title: title,
      content: content,
      userId: uid,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await _notesCollection.add(note.toFirestore());
  }

  Future<void> updateNote(String id, String title, String content) async {
    await _notesCollection.doc(id).update({
      'title': title,
      'content': content,
      'updated_at': Timestamp.fromDate(DateTime.now()),
    });
  }

  Future<void> deleteNote(String id) async {
    await _notesCollection.doc(id).delete();
  }
}
