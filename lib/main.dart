import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:paintone/firebase_options.dart';
import 'package:paintone/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // TODO: Initialize Isar when schemas are generated
  // await IsarService.init();

  runApp(
    const ProviderScope(
      child: PaintOneApp(),
    ),
  );
}
