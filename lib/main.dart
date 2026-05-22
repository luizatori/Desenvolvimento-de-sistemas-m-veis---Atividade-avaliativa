import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:app_swordsandbooks/core/theme.dart';
import 'package:app_swordsandbooks/firebase_options.dart'; 
import 'package:app_swordsandbooks/features/auth/screens/login_screen.dart';
import 'package:app_swordsandbooks/carga_livros.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // =========================================================================
  // FORJA DE DADOS (CARGA DO FIRESTORE)
  // =========================================================================
  await injetarLivrosMedievais(); 
  
  runApp(const SwordsAndBooksApp());
}

class SwordsAndBooksApp extends StatelessWidget {
  const SwordsAndBooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Swords and Books',
      debugShowCheckedModeBanner: false,
      theme: MedievalTheme.themeData,
      home: const LoginScreen(),
    );
  }
}