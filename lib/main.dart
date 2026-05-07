import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app/data/services/auth_service.dart';
import 'app/data/services/connectivity_service.dart';
import 'app/data/services/firestore_service.dart';
import 'app/modules/auth/controllers/auth_controller.dart';
import 'app/routes/app_pages.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    
    // Lock orientation for professional feel
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    
    // Set system overlay style for immersive experience
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));

    await Firebase.initializeApp();

    // Initialize Services sequentially to ensure proper dependency tree
    await Get.putAsync(() async => AuthService());
    await Get.putAsync(() async => ConnectivityService());
    await Get.putAsync(() async => FirestoreService());
    
    // AuthController is permanent to handle global auth state UI
    Get.put(AuthController(), permanent: true);

    runApp(const MyApp());
  } catch (e) {
    debugPrint("App Initialization Error: $e");
    runApp(MaterialApp(home: Scaffold(body: Center(child: Text("Error: $e")))));
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Notes App",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      
      // Premium Routing Transitions
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 500),
      
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F9FE),
        
        // Define a sophisticated Color Scheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          primary: const Color(0xFF6366F1), // Indigo
          secondary: const Color(0xFF10B981), // Emerald
          surface: Colors.white,
          error: const Color(0xFFEF4444),
        ),
        
        // Typography Optimization
        textTheme: GoogleFonts.outfitTextTheme().copyWith(
          displayLarge: GoogleFonts.outfit(fontWeight: FontWeight.w800),
          titleLarge: GoogleFonts.outfit(fontWeight: FontWeight.w700),
        ),
        
        // Component Themes
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Color(0xFF1F2937)),
        ),
        
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
    );
  }
}
