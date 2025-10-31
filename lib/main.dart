import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:trion_customer/view/screen/dashboard_screen.dart';
import 'package:trion_customer/view/screen/login_screen.dart';
import 'package:trion_customer/view/screen/splash_screen.dart';
import 'package:trion_customer/view/screen/welcome_screen.dart';
import 'controllers/complaint_services.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );


  Get.lazyPut(() => ComplaintController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/walkthrough': (context) => const WalkthroughScreen(),
        // '/dashboard': (context) => const DashboardScreen(),
        '/login': (context) => const LoginScreen(),
        // '/signup': (context) =>  SignUpScreen(),
      },
    );
  }
}
