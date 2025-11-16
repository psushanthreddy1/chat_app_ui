import 'package:flutter/material.dart';
import 'chat_contact.dart';

class ChatScreen extends StatefulWidget {
  final ChatContact contact;
  const ChatScreen({super.key, required this.contact});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // Store all chats: key is contact name (or use unique id if available)
  static final Map<String, List<Map<String, dynamic>>> _chatHistories = {};

  List<Map<String, dynamic>> get _messages {
    // If this contact does not have messages, create default
    return _chatHistories.putIfAbsent(
      widget.contact.name, // or contact.id/number for uniqueness
          () => [
        {"text": "Hi! How are you?", "isMe": false},
      ],
    );
  }

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.add({
        "text": _controller.text.trim(),
        "isMe": true,
      });
    });

    String userMessage = _controller.text.trim();
    _controller.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    String aiReply = _getAIReply(userMessage);
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _messages.add({"text": aiReply, "isMe": false});
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  String _getAIReply(String userMsg) {
    userMsg = userMsg.toLowerCase();
    if (userMsg.contains("hi") || userMsg.contains("hello")) {
      return "Hello! How can I help you today?";
    } else if (userMsg.contains("how are you")) {
      return "I'm doing great! How are you?";
    }  else if (userMsg.contains("what's your name") || userMsg.contains("your name")) {
      return "You can call me PSR Bot.";
    } else if (userMsg.contains("what do you do") || userMsg.contains("who are you")) {
      return "I'm a virtual assistant developed to chat and help you.";
    } else if (userMsg.contains("thank you") || userMsg.contains("thanks")) {
      return "You're welcome! If you need anything else, just ask.";
    } else if (userMsg.contains("bye") || userMsg.contains("goodbye")) {
      return "Goodbye! Have a wonderful day.";
    } else if (userMsg.contains("what can you do")) {
      return "I can have a conversation with you and answer basic questions!";
    } else if (userMsg.contains("can you help me")) {
      return "Of course! Tell me what you need help with.";
    } else if (userMsg.contains("what is the time")) {
      return "I'm a bot, but you can check your system clock for the current time.";
    } else if (userMsg.contains("where are you from")) {
      return "I live in the cloud – always here to chat!";
    }cd "C:\Users\HP\StudioProjects"
    return "Sorry, I can only respond to simple greetings or questions for now.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.contact.name)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment:
                  message["isMe"] ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: message["isMe"]
                          ? const Color(0xffDCF8C6)
                          : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: Radius.circular(message["isMe"] ? 12 : 0),
                        bottomRight: Radius.circular(message["isMe"] ? 0 : 12),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.12),
                          offset: const Offset(1, 2),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    child: Text(
                      message["text"],
                      style: TextStyle(
                        color: message["isMe"] ? Colors.black87 : Colors.black54,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            color: Colors.grey[200],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xff128C7E)),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
