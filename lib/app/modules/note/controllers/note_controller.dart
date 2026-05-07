import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/note_model.dart';
import '../../../data/services/firestore_service.dart';

class NoteController extends GetxController {
  final FirestoreService _firestoreService = Get.find<FirestoreService>();

  final titleController = TextEditingController();
  final contentController = TextEditingController();
  
  final RxBool isLoading = false.obs;
  final RxBool isEdit = false.obs;
  String? noteId;

  @override
  void onInit() {
    super.onInit();
    final note = Get.arguments as NoteModel?;
    if (note != null) {
      isEdit.value = true;
      noteId = note.id;
      titleController.text = note.title;
      contentController.text = note.content;
    }
  }

  Future<void> saveNote() async {
    if (titleController.text.isEmpty || contentController.text.isEmpty) {
      Get.snackbar("Error", "Title and content cannot be empty",
          snackPosition: SnackPosition.TOP);
      return;
    }

    try {
      isLoading.value = true;
      if (isEdit.value) {
        await _firestoreService.updateNote(
            noteId!, titleController.text, contentController.text);
      } else {
        await _firestoreService.addNote(
            titleController.text, contentController.text);
      }
      Get.back();
      Get.snackbar("Success", "Note saved successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green.withValues(alpha:0.1),
          colorText: Colors.green[800]);
    } catch (e) {
      Get.snackbar("Error", e.toString(), 
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withValues(alpha:0.1),
          colorText: Colors.red[800]);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    contentController.dispose();
    super.onClose();
  }
}
