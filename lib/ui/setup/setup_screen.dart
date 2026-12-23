import 'package:evently_john/core/extension/context_extension.dart';
import 'package:evently_john/core/extension/widget_extension.dart';
import 'package:evently_john/core/l10n/app_localizations.dart';
import 'package:evently_john/core/provider/app_config_provider.dart';
import 'package:evently_john/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Directionality(
          textDirection: .ltr,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              spacing: 8,
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/logo_${provider.isDark ? "dark" : "light"}.png",
                    width: context.width * 0.4,
                  ),
                ),
                Expanded(
                  child: Image.asset(
                    "assets/images/setup_${provider.isDark ? "dark" : "light"}.png",
                    height: .infinity,
                  ),
                ),
                Text(
                  localizations.personalizeYourExperience,
                  style: context.titleMedium,
                ),
                Text(
                  localizations.setupDescription,
                  style: context.bodyLarge,
                ),
                Row(
                  children: [
                    Text(localizations.theme, style: context.labelMedium),
                    Spacer(),
                    _selectionChip(
                      child: Icon(
                        Icons.dark_mode,
                        color: provider.isDark
                            ? Colors.white
                            : context.colors.primary,
                      ),
                      context: context,
                      isSelected: provider.isDark,
                      onTap: () {
                        provider.changeTheme(ThemeMode.dark);
                      },
                    ),
                    8.horizontalSpacing,
                    _selectionChip(
                      child: Icon(
                        Icons.light_mode,
                        color: provider.isEnglish
                            ? Colors.white
                            : Colors.white,
                      ),
                      context: context,
                      isSelected: !provider.isDark,
                      onTap: () {
                        provider.changeTheme(ThemeMode.light);
                      },
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(localizations.language, style: context.labelMedium),
                    Spacer(),
                    _selectionChip(
                      child: Text(
                        localizations.english,
                        style: context.labelMedium?.copyWith(
                          color: provider.isEnglish
                              ? Colors.white
                              : context.colors.primary,
                        ),
                      ),
                      context: context,
                      isSelected: provider.isEnglish,
                      onTap: () {
                        provider.changeLanguage("en");
                      },
                    ),
                    8.horizontalSpacing,
                    _selectionChip(
                      child: Text(
                        localizations.arabic,
                        style: context.labelMedium?.copyWith(
                          color: !provider.isEnglish
                              ? Colors.white
                              : context.colors.primary,
                        ),
                      ),
                      context: context,
                      isSelected: !provider.isEnglish,
                      onTap: () {
                        provider.changeLanguage("ar");
                      },
                    ),
                  ],
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  },
                  child: Text(localizations.letsStart),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectionChip({
    required Widget child,
    required bool isSelected,
    required Function() onTap,
    required BuildContext context,
  }) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: context.colors.primary,
            width: 1,
          ),
        ),
        child: child,
      ),
    );
  }
}