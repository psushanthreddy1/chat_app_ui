import 'package:flutter/material.dart';
import 'chat_contact.dart';

final List<ChatContact> contacts = [
  ChatContact(
    name: "Deepak",
    lastMessage: "Let’s meet tomorrow.",
    imageUrl: "https://randomuser.me/api/portraits/men/11.jpg",
    time: "09:00",
  ),
  ChatContact(
    name: "Praveen",
    lastMessage: "Assignment done?",
    imageUrl: "https://randomuser.me/api/portraits/men/22.jpg",
    time: "08:47",
  ),
  ChatContact(
    name: "Nandhu",
    lastMessage: "I’ll call you.",
    imageUrl: "https://randomuser.me/api/portraits/men/33.jpg",
    time: "Yesterday",
  ),
];

class ContactsListScreen extends StatelessWidget {
  final void Function(ChatContact contact) onContactTap;
  const ContactsListScreen({super.key, required this.onContactTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(contact.imageUrl),
          ),
          title: Text(contact.name),
          subtitle: Text(contact.lastMessage),
          trailing: Text(contact.time, style: TextStyle(fontSize: 12)),
          onTap: () => onContactTap(contact),
        );
      },
    );
  }
}
