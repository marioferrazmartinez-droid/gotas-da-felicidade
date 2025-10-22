import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'auth_service.dart';
import 'app.dart';
import 'login_screen.dart';
import 'theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final themeService = ThemeService();
  final isDark = await themeService.loadTheme();

  runApp(GotasDaFelicidadeApp(themeService: themeService, initialDark: isDark));
}

class GotasDaFelicidadeApp extends StatefulWidget {
  final ThemeService themeService;
  final bool initialDark;

  const GotasDaFelicidadeApp({
    super.key,
    required this.themeService,
    required this.initialDark,
  });

  @override
  State<GotasDaFelicidadeApp> createState() => _GotasDaFelicidadeAppState();
}

class _GotasDaFelicidadeAppState extends State<GotasDaFelicidadeApp> {
  late bool _isDarkMode;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.initialDark;
  }

  Future<void> _toggleTheme(bool value) async {
    setState(() => _isDarkMode = value);
    await widget.themeService.saveTheme(value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gotas da Felicidade',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeService.lightTheme,
      darkTheme: ThemeService.darkTheme,
      home: StreamBuilder(
        stream: _authService.authStateChanges,
        builder: (context, snapshot) {
          // 🔹 Carregando estado do Firebase
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                child: CircularProgressIndicator(color: Colors.blueAccent),
              ),
            );
          }

          // 🔹 Usuário autenticado → vai direto para o app
          if (snapshot.hasData) {
            return AppPage(
              isDarkMode: _isDarkMode,
              onToggleTheme: _toggleTheme,
            );
          }

          // 🔹 Caso contrário → exibe tela de login
          return LoginScreen(
            isDarkMode: _isDarkMode,
            onToggleTheme: _toggleTheme,
            onLoginSuccess: () {},
          );
        },
      ),
    );
  }
}
