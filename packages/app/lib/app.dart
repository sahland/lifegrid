import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LifeGridApp extends StatelessWidget {
  const LifeGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => PlaceholderScreen(title: 'Home'),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (_, __) => PlaceholderScreen(title: 'Onboarding'),
        ),
        GoRoute(
          path: '/life',
          builder: (_, __) => PlaceholderScreen(title: 'life'),
        ),
      ]
    );

    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      title: 'LifeGrid',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
    );
  }
}

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title Screen')),
    );
  }
}