import 'package:flutter/material.dart';
import 'package:hw6second/callPage.dart';
import 'package:hw6second/contactPage.dart';
import 'package:hw6second/settingsPage.dart';

class AppDrawer extends StatelessWidget {
  final bool isDark;
  final Function(bool) onToggleTheme;

  const AppDrawer({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final telegramBlue = const Color(0xFF2AABEE);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 170,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: telegramBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 34, color: Color(0xFF2AABEE)),
                ),
                SizedBox(height: 12),
                Text(
                  'A1DAR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('+996 700 345 345', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          drawerItim(
            context,
            icon: Icons.chat,
            title: 'Chats',
            onTap: () => Navigator.pop(context),
          ),
          drawerItim(
            context,
            icon: Icons.call,
            title: 'Call',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CallPage()),
              );
            },
          ),
          drawerItim(
            context,
            icon: Icons.person_2,
            title: 'Contacts',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ContactPage()),
              );
            },
          ),
          const Divider(),
          drawerItim(
            context,
            icon: Icons.settings,
            title: 'Settings',
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) =>  SettingsPage()));
            },
          ),
          drawerItim(
            context,
            icon: Icons.help_outline,
            title: 'Help',
            onTap: () {},
          ),
          SwitchListTile(
            title: const Text("Тёмная тема"),
            value: isDark,
            onChanged: onToggleTheme,
            secondary: const Icon(Icons.dark_mode),
          ),
        ],
      ),
    );
  }
  
  Widget drawerItim(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}