import 'package:flutter/material.dart';
import 'package:whatsaapclone/routes/approutes.dart';
import 'package:whatsaapclone/states/app_state.dart';

import 'auth_Module/otpverify_screen.dart';
import 'auth_Module/phonelogin_screen.dart';
import 'auth_Module/phonesetup_screen.dart';
import 'auth_Module/splash_screen.dart';
import 'home_Tabs/home_Screen.dart';

class SpotChatApp extends StatefulWidget {
  const SpotChatApp({super.key});

  @override
  State<SpotChatApp> createState() => _SpotChatAppState();
}

class _SpotChatAppState extends State<SpotChatApp> {
  late final AppState state;

  @override
  void initState() {
    super.initState();
    state = AppState();
  }

  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: state,
      child: MaterialApp(
        title: 'SpotChat',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF075E54),
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFF3F6F8),
        ),
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashScreen(),
          AppRoutes.phoneLogin: (_) => const PhoneLoginScreen(),
          AppRoutes.profileSetup: (_) => const ProfileSetupScreen(),
          AppRoutes.home: (_) => const HomeShellScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == AppRoutes.otpVerify) {
            final phone = (settings.arguments as String?) ?? '';
            return MaterialPageRoute(
              builder: (_) => OtpVerifyScreen(phone: phone),
            );
          }
          return null;
        },
      ),
    );
  }
}
