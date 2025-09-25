import 'package:exa_app/3_dars/ui/write_to_db_page.dart';
import 'package:exa_app/3_dars/view_model/theme_provider.dart';
import 'package:exa_app/l10n/app_localizations.dart';
import 'package:exa_app/l10n/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String userName = "Foydalanuvchi";

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? "Foydalanuvchi";
    });
  }

  Future<void> _saveUserName(String newName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', newName);
  }

  void _showEditNameDialog() {
    final t = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: userName);

    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text(t.editUsername),
            content: TextField(
              controller: nameController,
              decoration: InputDecoration(hintText: t.enterNewName),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.cancel),
              ),
              TextButton(
                onPressed: () {
                  final newName = nameController.text.trim();
                  if (newName.isNotEmpty) {
                    _saveUserName(newName);
                    setState(() {
                      userName = newName;
                    });
                    Navigator.pop(context);
                  }
                },
                child: Text(t.save),
              ),
            ],
          ),
    );
  }

  void _showLanguageDialog() {
    final t = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text(t.changeLanguage),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.language),
                  title: const Text('Oʻzbekcha'),
                  onTap: () {
                    context.read<LocaleProvider>().setLocale(
                      const Locale('uz'),
                    );
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: const Text('English'),
                  onTap: () {
                    context.read<LocaleProvider>().setLocale(
                      const Locale('en'),
                    );
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: const Text('Русский'),
                  onTap: () {
                    context.read<LocaleProvider>().setLocale(
                      const Locale('ru'),
                    );
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
    );
  }

  Future<void> _launchEmail() async {
    final t = AppLocalizations.of(context)!;
    final String subject = Uri.encodeComponent(t.emailSubject);
    final String body = Uri.encodeComponent(t.emailBody);

    final String email =
        'mailto:gamegamer111999@gmail.com?subject=$subject&body=$body';

    final Uri emailUri = Uri.parse(email);

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(t.emailError)));
      }
    }
  }

  void _showThemeDialog() {
    final t = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text(t.appTheme),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.wb_sunny),
                  title: const Text('Light'),
                  onTap: () {
                    context.read<ThemeProvider>().setThemeMode(ThemeMode.light);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.nights_stay),
                  title: const Text('Dark'),
                  onTap: () {
                    context.read<ThemeProvider>().setThemeMode(ThemeMode.dark);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.brightness_auto),
                  title: const Text('System'),
                  onTap: () {
                    context.read<ThemeProvider>().setThemeMode(
                      ThemeMode.system,
                    );
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          ColoredBox(
            color: Theme.of(context).colorScheme.primary,
            child: SafeArea(
              bottom: false,
              child: Container(
                padding: const EdgeInsets.all(16),
                color: Theme.of(context).colorScheme.primary,
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        onPressed: _showEditNameDialog,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: Text(t.addThought),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => WriteToDbPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.color_lens),
            title: Text(t.appTheme),
            onTap: _showThemeDialog,
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(t.changeLanguage),
            onTap: () => _showLanguageDialog(),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: Text(t.contactUs),
            onTap: _launchEmail,
          ),
          ListTile(
            leading: const Icon(Icons.star_border),
            title: Text(t.appRate),
            onTap: () {
              const url =
                  'https://play.google.com/store/apps/details?id=com.example';
              launchUrl(Uri.parse(url));
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(t.appAbout),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Minds App',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(
                  Icons.lightbulb,
                  color: Colors.blue,
                ),
                children: [Text(t.appAbout1)],
              );
            },
          ),
        ],
      ),
    );
  }
}
