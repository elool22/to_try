// Fix: harden Firebase initialization with logging and fallback guidance.

import 'dart:developer' as developer;

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '80MainProvider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await _initializeFirebase();
  } catch (error, stackTrace) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'app main',
        context: ErrorDescription('initializing Firebase'),
      ),
    );
  }

  runApp(const MyApp());
}

Future<void> _initializeFirebase() async {
  if (Firebase.apps.isNotEmpty) {
    return;
  }

  // When firebase_options.dart is generated (run `flutterfire configure`),
  // replace this initializer with:
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  try {
    await Firebase.initializeApp();
    developer.log(
      'Firebase initialized without generated firebase_options.dart. '
      'Run `flutterfire configure` to add platform-specific options.',
      name: 'FirebaseInit',
    );
  } on FirebaseException catch (error, stackTrace) {
    developer.log(
      'Firebase initialization failed.',
      name: 'FirebaseInit',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
    rethrow;
  }
}
