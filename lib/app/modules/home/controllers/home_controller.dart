import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../data/models/note_model.dart';
import '../../../data/services/connectivity_service.dart';
import '../../../data/services/firestore_service.dart';

class HomeController extends GetxController {
  final FirestoreService _firestoreService = Get.find<FirestoreService>();
  final ConnectivityService _connectivityService = Get.find<ConnectivityService>();

  final RxList<NoteModel> notes = <NoteModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool isError = false.obs;
  
  RxBool get isOnline => _connectivityService.isOnline;

  @override
  void onInit() {
    super.onInit();
    _initNotesStream();
  }

  void _initNotesStream() {
    isLoading.value = true;
    notes.bindStream(_firestoreService.getNotes());

    notes.listen((data) {
      isLoading.value = false;
      isError.value = false;
    }, onError: (err) {
      isLoading.value = false;
      isError.value = true;
      Get.snackbar(
        "Sync Error", 
        "Failed to fetch latest notes. Checking offline cache...",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange.withValues(alpha:0.1),
      );
    });
  }

  Future<void> deleteNote(String id) async {
    try {
      await _firestoreService.deleteNote(id);
      Get.snackbar("Success", "Note deleted",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green.withValues(alpha:0.1),
          colorText: Colors.green[800]);
    } catch (e) {
      Get.snackbar("Error", "Could not delete note: $e",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withValues(alpha:0.1),
          colorText: Colors.red[800]);
    }
  }

  void retry() {
    _initNotesStream();
  }
}
