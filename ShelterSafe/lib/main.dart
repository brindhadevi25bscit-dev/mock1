import 'package:flutter/material.dart';
import 'screens/main_shell.dart';
import 'screens/welcome_screen.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';
import 'widgets/illustrations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ShelterSafeApp());
}

class ShelterSafeApp extends StatefulWidget {
  final AppState? injectedState;

  const ShelterSafeApp({super.key, this.injectedState});

  @override
  State<ShelterSafeApp> createState() => _ShelterSafeAppState();
}

class _ShelterSafeAppState extends State<ShelterSafeApp> {
  late final AppState _appState;
  late final bool _ownsState;

  @override
  void initState() {
    super.initState();
    if (widget.injectedState != null) {
      _appState = widget.injectedState!;
      _ownsState = false;
    } else {
      _appState = AppState();
      _ownsState = true;
      _appState.init();
    }
  }

  @override
  void dispose() {
    if (_ownsState) {
      _appState.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _appState,
      child: AnimatedBuilder(
        animation: _appState,
        builder: (context, _) {
          return MaterialApp(
            title: 'ShelterSafe',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: _appState.themeMode,
            home: _appState.isInitialized
                ? (_appState.isSignedIn
                    ? const MainShell()
                    : const WelcomeScreen())
                : const _SplashScreen(),
          );
        },
      ),
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShelterSafeLogo(size: 88),
            SizedBox(height: 18),
            Text(
              'ShelterSafe',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
            SizedBox(height: 16),
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
