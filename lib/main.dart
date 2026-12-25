import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MessengerApp());
}

class MessengerApp extends StatelessWidget {
  const MessengerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mesajlar'),
        ),
        body: const ChatList(),
      ),
    );
  }
}

class ChatItem {
  final String name;
  final String message;
  final String time;

  const ChatItem({required this.name, required this.message, required this.time});
}

class ChatList extends StatelessWidget {
  const ChatList({super.key});

  static const List<ChatItem> chats = [
    ChatItem(name: 'Ahmet', message: 'Selam, ne yapıyorsun?', time: '10:15'),
    ChatItem(name: 'Zeynep', message: 'Toplantı notlarını gönderdim.', time: '09:45'),
    ChatItem(name: 'Mehmet', message: 'Akşama görüşürüz.', time: 'Dün'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return ListTile(
          leading: CircleAvatar(
            child: Text(chat.name[0]),
          ),
          title: Text(chat.name),
          subtitle: Text(chat.message),
          trailing: Text(chat.time),
        );
      },
    );
  }
}
