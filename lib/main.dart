import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_core/firebase_core.dart';
import 'app.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase (Optional: Add your firebase options for web/android/ios)
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Warning: Firebase initialization failed: $e");
  }

  // Initialize Dotenv
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    debugPrint("Warning: .env file not found or failed to load: $e");
  }
  
  // Initialize Storage Service
  await StorageService.instance.init();

  runApp(
    const ProviderScope(
      child: NexHireApp(),
    ),
  );
}
