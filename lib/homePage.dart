import 'package:flutter/material.dart';
import 'package:hw6second/appDrawer.dart';

class HomePage extends StatelessWidget {
  final bool isDark;
  final Function(bool) onToggleTheme;
  const HomePage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Telegram')),
      drawer: AppDrawer(isDark: isDark, onToggleTheme: onToggleTheme),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Text('I')),
            title: Text('Isa'),
            subtitle: Text('Эртен саат канчага?'),
            trailing: Text('23:54'),
          ),
          Divider(),

          ListTile(
            leading: CircleAvatar(child: Text('М')),
            title: Text('Мама'),
            subtitle: Text('Нан ала кел'),
            trailing: Text('12:34'),
          ),
          Divider(),

          ListTile(
            leading: CircleAvatar(child: Text('A')),
            title: Text('Ahmad'),
            subtitle: Text('Photo 🖼️'),
            trailing: Text('16:34'),
          ),
          Divider(),
        ],
      ),
    );
  }
}
