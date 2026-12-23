import 'package:evently_john/core/provider/app_config_provider.dart';
import 'package:evently_john/core/utils/app_validation.dart';
import 'package:evently_john/data/firebase/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/extension/context_extension.dart';
import '../../core/extension/widget_extension.dart';
import '../../core/routes/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<FormFieldState<String>> _confirmPasswordFieldKey =
      GlobalKey<FormFieldState<String>>();
  final TextEditingController _nameController = TextEditingController(text: "kerolos");
  final TextEditingController _emailController = TextEditingController(text: "kerolos@gmail.com");
  final TextEditingController _passwordController = TextEditingController(text: "P@ssw0rd");
  final TextEditingController _confirmPasswordController =
      TextEditingController(text: "P@ssw0rd");

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

bool _isLoading = false;
  void _onRegisterPressed() async{
    if(_isLoading) return;
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });
      try{
       User? user =  await AuthService.signUpWithEmailAndPassword(
            _emailController.text,
            _passwordController.text,

            _nameController.text
        );
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Created Successfully"),backgroundColor: Colors.green,));
      Navigator.pop(context);
      }catch(e){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()),backgroundColor: Colors.red,));
      } finally{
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
            key: _formKey,
            child: ListView(
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/logo_${provider.isDark ? "dark" : "light"}.png",
                    width: context.width * 0.4,
                  ),
                ),
                48.verticalSpacing,
                Text(context.localizations.createYourAccount,style: context.titleLarge?.copyWith(
                    color: context.colors.primary,
                    fontWeight: .bold
                )),
                24.verticalSpacing,
                Column(
                  spacing: 16,
                  children: [
                    TextFormField(
                      controller: _nameController,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      autovalidateMode: .onUserInteraction,
                      validator: (value) =>
                          AppValidation.validateName(value, context),
                      decoration: InputDecoration(
                        hint: Text(context.localizations.enterYourName),
                        prefixIcon: const Icon(Icons.person_outline),
                      ),
                    ),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autovalidateMode: .onUserInteraction,
                      validator: (value) =>
                          AppValidation.validateEmail(value, context),
                      decoration: InputDecoration(
                        hint: Text(context.localizations.enterYourEmail),
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                    ),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.next,
                      autovalidateMode: .onUserInteraction,
                      onChanged: (_) {
                        if (_confirmPasswordController.text.isNotEmpty) {
                          _confirmPasswordFieldKey.currentState?.validate();
                        }
                      },
                      validator: (value) =>
                          AppValidation.validatePassword(value, context),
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
                    TextFormField(
                      key: _confirmPasswordFieldKey,
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      autovalidateMode: .onUserInteraction,
                      validator: (value) =>
                          AppValidation.validateConfirmPassword(
                            value,
                            _passwordController.text,
                            context,
                          ),
                      decoration: InputDecoration(
                        hint: Text(context.localizations.confirmYourPassword),
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                52.verticalSpacing,
                FilledButton(
                  onPressed: _onRegisterPressed,
                  child: _isLoading ? const CircularProgressIndicator(
                    color: Colors.white,
                  ) :Text(context.localizations.signUp),
                ),
                24.verticalSpacing,
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(context.localizations.alreadyHaveAnAccount,style: context.bodyMedium,),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                      ),
                      onPressed: (){
                        Navigator.pushNamed(context, AppRoutes.login);
                      },
                      child: Text(context.localizations.login,style: context.bodyMedium?.copyWith(
                        color: context.colors.primary,
                        decoration: TextDecoration.underline,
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
                        color: context.colors.surface,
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
                        color: context.colors.surface,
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
                      Text(context.localizations.signUpWithGoogle),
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
