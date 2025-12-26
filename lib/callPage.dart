
import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Call')),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Text('I'),),
             title: Text('Isa'),
          subtitle: Text('вчера'),
          trailing: Icon(Icons.arrow_upward, color: Colors.green,),
        ),
        

        ListTile(
          leading: CircleAvatar(child: Text('М')),
          title: Text('Мама'),
          subtitle: Text('5 минут назад'),
          trailing: Icon(Icons.arrow_upward, color: Colors.green,),
        ),
        

        ListTile(
          leading: CircleAvatar(child: Text('A')),
          title: Text('Ahmad'),
          subtitle: Text('16:43'),
          trailing: Icon(Icons.arrow_downward, color: Colors.red,),
        ),
          
        ],
      )
    );
  }
}