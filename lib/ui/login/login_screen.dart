import 'package:evently_john/core/extension/widget_extension.dart';
import 'package:evently_john/core/provider/app_config_provider.dart';
import 'package:evently_john/core/routes/app_routes.dart';
import 'package:evently_john/core/utils/app_validation.dart';
import 'package:evently_john/data/firebase/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/extension/context_extension.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _isLoading = false;

  void _loginPress()async{
    if(formKey.currentState!.validate()){
      try{

        setState(() {
          _isLoading = true;
        });
        User? user = await AuthService.signInWithEmailAndPassword(_emailController.text, _passwordController.text);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Logged in Successfully"),backgroundColor: Colors.green,));
      Navigator.pushNamed(context, AppRoutes.home);

      }catch(e){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()),backgroundColor: Colors.red,));
      }finally{
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/logo_${provider.isDark ? "dark" : "light"}.png",
                    width: context.width * 0.4,
                  ),
                ),
                48.verticalSpacing,
                Text(context.localizations.loginToYourAccount,style: context.titleLarge?.copyWith(
                  color: context.colors.primary,
                  fontWeight: .bold
                )),
                24.verticalSpacing,
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: .onUserInteraction,
                  validator: (value) => AppValidation.validateEmail(value, context),
                  decoration: InputDecoration(
                    hint: Text(context.localizations.enterYourEmail),
                    prefixIcon: const Icon(Icons.email),
                  ),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: .onUserInteraction,
                  validator: (value) =>
                      AppValidation.validateLoginPassword(value, context),
                  decoration: InputDecoration(
                    hint: Text(context.localizations.enterYourPassword),
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),
                ),
                8.verticalSpacing,
                Row(
                  mainAxisAlignment: .end,
                  children: [
                    TextButton(
                        onPressed: (){
                          Navigator.pushNamed(context, AppRoutes.forgetPassword);
                        },
                        child: Text(context.localizations.forgetPassword,style: context.bodyMedium?.copyWith(
                          color: context.colors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: context.colors.primary,
                        ),)
                    ),
                  ],
                ),
                48.verticalSpacing,
                FilledButton(
                    onPressed: _loginPress,
                    child: _isLoading ? const CircularProgressIndicator(
                      color: Colors.white,
                    ) :Text(context.localizations.login),
                ),
                48.verticalSpacing,
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(context.localizations.dontHaveAnAccount,style: context.bodyMedium,),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                      ),
                        onPressed: (){
                        Navigator.pushNamed(context, AppRoutes.register);
                        },
                        child: Text(context.localizations.signUp,style: context.bodyMedium?.copyWith(
                          color: context.colors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: context.colors.primary,
                        ),),
                    ),
                  ],
                ),
                32.verticalSpacing,
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Expanded(
                      child: Divider(
                        color: context.colors.primary,
                        thickness: 1,
                      ),
                    ),
                    8.horizontalSpacing,
                    Text(context.localizations.or,style: context.bodyLarge?.copyWith(
                      color: context.colors.primary,
                    ),),
                    8.horizontalSpacing,
                    Expanded(
                      child: Divider(
                        color: context.colors.primary,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                24.verticalSpacing,
                OutlinedButton(
                    onPressed: (){
                      // todo login with google
                    },
                    child: Row(
                      spacing: 16,
                      mainAxisAlignment: .center,
                      children: [
                        Image.asset("assets/images/google_img.png",height: 24,width: 24,),
                        Text(context.localizations.loginWithGoogle),
                      ],
                    ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
