import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'providers/etiquetas_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/registro_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/crear_etiqueta_screen.dart';
import 'screens/nosotros_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EtiquetasProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Etiquetas Express',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme, // Nuevo tema
            darkTheme: AppTheme.darkTheme, // Nuevo tema oscuro
            themeMode: themeProvider.themeMode,
            initialRoute: '/',
            routes: {
              '/': (context) => const SplashScreen(),
              '/home': (context) => const HomeScreen(),
              '/login': (context) => const LoginScreen(),
              '/registro': (context) => const RegistroScreen(),
              '/dashboard': (context) => const DashboardScreen(),
              '/crear-etiqueta': (context) => const CrearEtiquetaScreen(),
              '/nosotros': (context) => const NosotrosScreen(),
            },
          );
        },
      ),
    );
  }
}
