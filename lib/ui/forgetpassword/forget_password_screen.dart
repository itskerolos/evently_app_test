import 'package:evently_john/core/extension/context_extension.dart';
import 'package:evently_john/core/extension/widget_extension.dart';
import 'package:evently_john/core/provider/app_config_provider.dart';
import 'package:evently_john/core/utils/app_validation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onResetPasswordPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      // todo reset password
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
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: context.colors.onPrimary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: context.colors.primary,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      context.localizations.forgetPassword,
                      style: context.labelSmall?.copyWith(
                        color: context.colors.onSurface,
                      ),
                    ),
                  ],
                ),
                34.5.verticalSpacing,
                Image.asset(
                  "assets/images/change-setting_${provider.isDark ? "dark" : "light"}.png",
                ),
                40.verticalSpacing,
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: .onUserInteraction,
                  validator: (value) =>
                      AppValidation.validateEmail(value, context),
                  decoration: InputDecoration(
                    hint: Text(context.localizations.enterYourEmail),
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                ),
                24.verticalSpacing,
                FilledButton(
                  onPressed: _onResetPasswordPressed,
                  child: Text(context.localizations.resetPassword),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
