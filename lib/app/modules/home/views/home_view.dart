import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../../../routes/app_pages.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildAppBar(authController),
              _buildOfflineBanner(),

              Obx(() {
                if (controller.isLoading.value && controller.notes.isEmpty) {
                  return _buildShimmerGrid();
                }

                if (controller.isError.value && controller.notes.isEmpty) {
                  return SliverFillRemaining(child: _buildErrorState());
                }

                if (controller.notes.isEmpty) {
                  return SliverFillRemaining(child: _buildEmptyState());
                }

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  sliver: SliverMasonryGrid.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    itemBuilder: (context, index) {
                      final note = controller.notes[index];
                      return FadeInUp(
                        duration: const Duration(milliseconds: 400),
                        delay: Duration(milliseconds: index * 50),
                        child: _buildNoteCard(note),
                      );
                    },
                    childCount: controller.notes.length,
                  ),
                );
              }),
            ],
          ),

          // Floating Bottom Navigation / FAB Area
          _buildFloatingDock(),
        ],
      ),
    );
  }

  Widget _buildAppBar(AuthController authController) {
    return SliverAppBar(
      floating: true,
      pinned: true,
      expandedHeight: 116,
      backgroundColor: const Color(0xFFF8F9FE).withValues(alpha:0.8),
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(color: const Color(0xFFF8F9FE)),
        titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
        title: Text(
          "My Space",
          style: GoogleFonts.outfit(
            color: const Color(0xFF111827),
            fontWeight: FontWeight.w800,
            fontSize: 24,
            letterSpacing: -0.5,
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: GestureDetector(
            onTap: () => _showLogoutDialog(authController),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha:0.05), blurRadius: 10)],
              ),
              child: const Icon(Icons.logout_rounded, color: Color(0xFFEF4444), size: 20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOfflineBanner() {
    return Obx(
      () => !controller.isOnline.value
          ? SliverToBoxAdapter(
              child: FadeInDown(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha:0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.cloud_off_rounded, color: Color(0xFFD97706), size: 18),
                      const SizedBox(width: 12),
                      Text(
                        "Offline Mode Active",
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF92400E),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : const SliverToBoxAdapter(child: SizedBox.shrink()),
    );
  }

  Widget _buildNoteCard(note) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha:0.03), blurRadius: 24, offset: const Offset(0, 12))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Get.toNamed(Routes.NOTE, arguments: note),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        note.title,
                        style: GoogleFonts.outfit(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF111827),
                          height: 1.2,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => _showDeleteConfirmation(note.id),
                      child: Icon(Icons.more_vert_rounded, color: Colors.black, size: 24),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  note.content,
                  maxLines: 8,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF4B5563),
                    fontSize: 14,
                    height: 1.6,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  DateFormat('MMM dd').format(note.updatedAt),
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: const Color(0xFF9CA3AF),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverMasonryGrid.count(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[200]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: index.isEven ? 200 : 150,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
            ),
          );
        },
        childCount: 6,
      ),
    );
  }

  Widget _buildFloatingDock() {
    return Positioned(
      bottom: 30,
      left: 0,
      right: 0,
      child: Center(
        child: FadeInUp(
          duration: const Duration(milliseconds: 600),
          delay: const Duration(milliseconds: 800),
          child: Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(0xFF1F2937),
              borderRadius: BorderRadius.circular(35),
              boxShadow: [
                BoxShadow(color: const Color(0xFF6366F1).withValues(alpha:0.3), blurRadius: 30, offset: const Offset(0, 15)),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () => Get.toNamed(Routes.NOTE),
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ZoomIn(child: Icon(Icons.auto_awesome_mosaic_rounded, size: 100, color: Colors.grey[200])),
          const SizedBox(height: 24),
          Text(
            "Begin Your Journey",
            style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: const Color(0xFF1F2937)),
          ),
          const SizedBox(height: 8),
          Text(
            "Capture your thoughts and ideas here.",
            style: GoogleFonts.outfit(color: const Color(0xFF9CA3AF), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline_rounded, size: 80, color: Color(0xFFEF4444)),
          const SizedBox(height: 16),
          Text("Failed to sync data", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700)),
          TextButton(onPressed: controller.retry, child: const Text("Reconnect")),
        ],
      ),
    );
  }

  void _showLogoutDialog(AuthController authController) {
    Get.dialog(
      FadeIn(
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
          title: Text("Sign Out?", style: GoogleFonts.outfit(fontWeight: FontWeight.w800)),
          content: Text("Are you sure you want to end your current session?", style: GoogleFonts.outfit()),
          actions: [
            TextButton(onPressed: () => Get.back(), child: const Text("Stay Connected")),
            ElevatedButton(
              onPressed: () {
                Get.back();
                authController.logout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text("Sign Out", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(String? id) {
    if (id == null) return;
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        title: const Text("Erase Note?"),
        content: const Text("This action will permanently remove this thought."),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("Keep it")),
          ElevatedButton(
            onPressed: () {
              controller.deleteNote(id);
              Get.back();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text("Erase", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
