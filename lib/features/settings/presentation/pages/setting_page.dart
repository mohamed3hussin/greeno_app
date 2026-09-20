import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:greeno_app/l10n/app_localizations.dart';

import '../cubit/language_cubit.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.setting),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.language),
            trailing: Text(
              Localizations.localeOf(context).languageCode == 'ar'
                  ? l10n.arabic
                  : l10n.english,
            ),
            onTap: () {
              _showLanguageDialog(context);
            },
          ),
        ],
      ),
    );
  }
}
void _showLanguageDialog(BuildContext context) {
  final languageCubit = context.read<LanguageCubit>();
  final l10n = AppLocalizations.of(context)!;
  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(l10n.chooseLanguage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(l10n.english),
              onTap: () {
                languageCubit.changeLanguage('en');
                Navigator.pop(dialogContext);
              },
            ),
            ListTile(
              title: Text(l10n.arabic),
              onTap: () {
                languageCubit.changeLanguage('ar');
                Navigator.pop(dialogContext);
              },
            ),
          ],
        ),
      );
    },
  );
}
