import 'package:evently_john/core/l10n/app_localizations.dart';
import 'package:evently_john/core/provider/app_config_provider.dart';
import 'package:evently_john/core/routes/app_routes.dart';
import 'package:evently_john/core/theme/app_colors.dart';
import 'package:evently_john/core/theme/app_theme_manager.dart';
import 'package:evently_john/ui/forgetpassword/forget_password_screen.dart';
import 'package:evently_john/ui/home/home_screen.dart';
import 'package:evently_john/ui/login/login_screen.dart';
import 'package:evently_john/ui/register/register_screen.dart';
import 'package:evently_john/ui/setup/setup_screen.dart';
import 'package:evently_john/ui/splash/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalMaterialLocalizations;
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppConfigProvider>(
      create: (context) => AppConfigProvider(),
      child: Consumer<AppConfigProvider>(
        builder: (context,provider,_) => MaterialApp(
          localizationsDelegates: [
            AppLocalizations.delegate, // Add this line
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale(provider.locale),
          debugShowCheckedModeBanner: false,
          themeMode: provider.themeMode,
          theme: AppThemeManager(LightColors()).theme,
          darkTheme: AppThemeManager(DarkColors()).theme,
          routes: {
            AppRoutes.splash : (context) => SplashScreen(),
            AppRoutes.setup : (context) => SetupScreen(),
            AppRoutes.login : (context) => LoginScreen(),
            AppRoutes.register : (context) => RegisterScreen(),
            AppRoutes.forgetPassword : (context) => ForgetPasswordScreen(),
            AppRoutes.home : (context) => HomeScreen(),
          },
          initialRoute: AppRoutes.splash,
        ),
      ),
    );
  }
}

