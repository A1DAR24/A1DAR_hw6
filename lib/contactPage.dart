
import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contacts')),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Text('I'),),
             title: Text('Isa'),
          subtitle: Text('был(а) недавно'),
        ),
        

        ListTile(
          leading: CircleAvatar(child: Text('М')),
          title: Text('Мама'),
          subtitle: Text('в сети'),
        ),
        

        ListTile(
          leading: CircleAvatar(child: Text('A')),
          title: Text('Ahmad'),
          subtitle: Text('был(а) долгое время назад'),
        ),
        

        ListTile(
          leading: CircleAvatar(child: Text('F')),
          title: Text('Flutter Group'),
          subtitle: Text('группа'),
        ),
          
        ],
      )
    );
  }
}
