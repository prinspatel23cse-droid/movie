import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart' as fb;
import 'package:myapp/app/routes/app_pages.dart';
import 'package:myapp/app/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await fb.Firebase.initializeApp(
    options: const fb.FirebaseOptions(
      apiKey: 'AIzaSyBUSLv96jmzFWODpo_okYJ-RDeJwS9PA28',
      authDomain: 'whether-68ef9.firebaseapp.com',
      projectId: 'whether-68ef9',
      storageBucket: 'whether-68ef9.firebasestorage.app',
      messagingSenderId: '1006655351178',
      appId: '1:1006655351178:web:04f79293dc07aa09dd4073',
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'CineBook',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
