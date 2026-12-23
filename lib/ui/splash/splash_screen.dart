import 'package:evently_john/core/provider/app_config_provider.dart';
import 'package:evently_john/core/routes/app_routes.dart';
import 'package:evently_john/data/firebase/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),(){
      if(AuthService.isUserLoggedIn()){
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }else{
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.setup, (route) => false,);
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final AppConfigProvider appConfigProvider = Provider.of<AppConfigProvider>(context);
   Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: Center(
                child: Image.asset(
                    "assets/images/logo_${appConfigProvider.isDark ? "dark" : "light" }.png",
                width: size.width*0.9
                ),
              ),
            ),
            Image.asset(
                "assets/images/branding_${appConfigProvider.isDark ? "dark" : "light" }.png",
                width: size.width*0.6
            ),
          ],
        ),
      ),
    );
  }
}
