import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/home_shell.dart';
import 'screens/onboarding_screen.dart';
import 'screens/sign_in_screen.dart';
import 'state/app_state.dart';
import 'theme.dart';
import 'widgets/common.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const CampusSphereApp());
}

class CampusSphereApp extends StatelessWidget {
  const CampusSphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusSphere',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ThemeMode.light,
      // On wide screens (web demo on a laptop) keep a phone-like column.
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE7E5F4),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ClipRect(child: child),
          ),
        ),
      ),
      home: const SignInScreen(child: ProfileGate()),
    );
  }
}

/// After sign-in: onboarding for new students, the app for everyone else.
class ProfileGate extends StatefulWidget {
  const ProfileGate({super.key});

  @override
  State<ProfileGate> createState() => _ProfileGateState();
}

class _ProfileGateState extends State<ProfileGate> {
  late Future<void> _loading;

  @override
  void initState() {
    super.initState();
    _loading = appState.loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _loading,
      builder: (context, snap) {
        if (snap.hasError) {
          return Scaffold(
            body: ErrorView(
              error: snap.error!,
              onRetry: () => setState(() => _loading = appState.loadProfile()),
            ),
          );
        }
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return ValueListenableBuilder(
          valueListenable: appState.profile,
          builder: (context, profile, _) =>
              profile == null ? const OnboardingScreen() : const HomeShell(),
        );
      },
    );
  }
}
