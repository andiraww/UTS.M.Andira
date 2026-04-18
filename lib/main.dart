import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/auth_controller.dart';
import 'controllers/counter_controller.dart';
import 'pages/login_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/counter_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => CounterController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') return MaterialPageRoute(builder: (_) => LoginPage());
        if (settings.name == '/dashboard') return MaterialPageRoute(builder: (_) => const DashboardPage());
        if (settings.name == '/counter') return MaterialPageRoute(builder: (_) => const CounterPage());
        if (settings.name != null && settings.name!.startsWith('/profile/')) {
          return MaterialPageRoute(builder: (_) => ProfilePage(username: settings.name!.split('/').last));
        }
        return null;
      },
    );
  }
}