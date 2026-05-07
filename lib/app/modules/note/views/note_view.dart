import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/note_controller.dart';

class NoteView extends GetView<NoteController> {
  const NoteView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.close_rounded, size: 24)),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Obx(
                () => FadeInRight(
                  duration: const Duration(milliseconds: 400),
                  child: TextButton(
                    onPressed: controller.isLoading.value ? null : controller.saveNote,
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1).withValues(alpha:0.1),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF6366F1)),
                          )
                        : Text(
                            "Keep Note",
                            style: GoogleFonts.outfit(
                              color: const Color(0xFF6366F1),
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                child: Column(
                  children: [
                    FadeIn(
                      duration: const Duration(milliseconds: 600),
                      child: TextField(
                        controller: controller.titleController,
                        style: GoogleFonts.outfit(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF111827),
                          height: 1.2,
                          letterSpacing: -0.5,
                        ),
                        decoration: InputDecoration(
                          hintText: "Untitled Note",
                          hintStyle: GoogleFonts.outfit(color: Colors.grey[200], fontWeight: FontWeight.w800),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    FadeIn(
                      duration: const Duration(milliseconds: 800),
                      delay: const Duration(milliseconds: 200),
                      child: TextField(
                        controller: controller.contentController,
                        maxLines: null,
                        style: GoogleFonts.outfit(
                          fontSize: 17,
                          color: const Color(0xFF4B5563),
                          height: 1.7,
                          fontWeight: FontWeight.w400,
                        ),
                        decoration: InputDecoration(
                          hintText: "Start expressing your thoughts here...",
                          hintStyle: GoogleFonts.outfit(color: Colors.grey[300], fontSize: 17),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
