// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/sign_in_screen.dart';
import 'screens/national_id_app.dart'; // <<< This file holds NationalIDAppScreen
import 'screens/consent_review_screen.dart';
 // make sure this file defines PassLogsScreen or adjust below

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neos ID App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      // Set the app to start at the '/' route
      initialRoute: '/',
      routes: {
        // The Sign-In / entry screen is the starting point
        '/': (context) => NationalDigitalIdSignIn(),

        // Consent review (example: pass a serviceName via arguments when navigating)
        // Example navigation: Navigator.pushNamed(context, '/consentReview', arguments: 'Example Service');
        '/consentReview': (context) => ConsentReviewScreen(
              serviceName: ModalRoute.of(context)!.settings.arguments as String? ??
                  'Service',
            ),

        // PassLog / PassLogs screen
        // Use '/passLog' to match the earlier conversation (ConsentReviewScreen navigates to '/passLog')
        '/passLog': (context) => const PassLogsScreen(),

        // Keep '/main' as an alias to the PassLogsScreen if your app expects it
        '/main': (context) => const PassLogsScreen(),
      },
    );
  }
}