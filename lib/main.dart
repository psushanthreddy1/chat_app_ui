import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'chat_contact.dart';
import 'contacts_list.dart';
import 'chat_screen.dart';

void main() => runApp(ChatApp());

class ChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat Box',
      theme: ThemeData(
        primaryColor: const Color(0xff128C7E),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xff25D366),
        ),
      ),
      home: PSRHome(),
    );
  }
}

class PSRHome extends StatefulWidget {
  @override
  State<PSRHome> createState() => _PSRHomeState();
}

class _PSRHomeState extends State<PSRHome> {
  ChatContact? _selectedContact;
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();


  Future<void> _pickProfilePhoto() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff128C7E),
        title: const Text('Chat Box'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == "Settings") {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Settings"),
                    content: const Text("Settings Screen Coming Soon!"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      ),
                    ],
                  ),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: "Settings", child: Text("Settings")),
            ],
          ),
        ],
      ),
      body: Row(
        children: [
          // Sidebar with tappable profile photo and settings
          Container(
            width: 90,
            color: Color(0xFF263238), // Blue-grey for modern look (or your accent)
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _pickProfilePhoto,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 22.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(width: 10),
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.grey[700],
                          backgroundImage: _profileImage != null
                              ? FileImage(_profileImage!)
                              : null,
                          child: _profileImage == null
                              ? Icon(Icons.person, color: Colors.white, size: 28)
                              : null,
                        ),
                        SizedBox(width: 10),

                      ],
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.settings, color: Colors.white, size: 32),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => Dialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        backgroundColor: Colors.black87,
                        child: Container(
                          width: 240,
                          padding: EdgeInsets.symmetric(vertical: 18, horizontal: 14),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _settingsMenuItem(Icons.computer, "General"),
                              _settingsMenuItem(Icons.manage_accounts, "Account"),
                              _settingsMenuItem(Icons.info_outline, "Help"),
                              Divider(color: Colors.white24),
                              _settingsMenuItem(Icons.person_outline, "Profile"),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
          SizedBox(
            width: 300,
            child: ContactsListScreen(
              onContactTap: (contact) {
                setState(() {
                  _selectedContact = contact;
                });
              },
            ),
          ),
          Expanded(
            child: _selectedContact == null
                ? Center(child: Text('Select a chat'))
                : ChatScreen(contact: _selectedContact!),
          ),
        ],
      ),
    );
  }

  Widget _settingsMenuItem(IconData icon, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          SizedBox(width: 18),
          Text(
            label,
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
