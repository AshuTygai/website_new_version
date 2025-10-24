import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:website_new_version/web_section/thank_you_page.dart';

import 'firebase_options.dart';
import 'web_section/hero_section.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => LaptopHeroSection(), // ✅ Home page
    ),
    GoRoute(
      path: '/thank-you',
      builder: (context, state) {
        final name = state.extra as Map<String, dynamic>;
        return ThankYouPage(
          number: name["number"],
          courseName: name["courseName"],
          name: name["name"],
        );
      }, // ✅ Thank you page
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      title: 'fluttersikho | Best Flutter Course in Hindi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}