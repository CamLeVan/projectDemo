import 'dart:async';
import 'package:flutter/material.dart';
import '../models/chat_message.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();

  final StreamController<List<ChatMessage>> _chatStreamController =
      StreamController<List<ChatMessage>>();
  final List<ChatMessage> _messages = [];

  @override
  void initState() {
    super.initState();
    _sendMessage("Chào bạn, EcoShop có thể giúp gì cho bạn?", isMe: false);
  }

  void _sendMessage(String text, {bool isMe = true}) {
    if (text.trim().isEmpty) return;

    final newMsg = ChatMessage(
      id: DateTime.now().toString(),
      text: text,
      isMe: isMe,
      timestamp: DateTime.now(),
    );
    _messages.insert(0, newMsg);
    _chatStreamController.sink.add(_messages);
    _controller.clear();

    if (isMe) {
      Future.delayed(const Duration(seconds: 1), () {
        _sendMessage(
          "EcoShop đã nhận được tin nhắn, chúng tôi sẽ xử lý ngay!",
          isMe: false,
        );
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _chatStreamController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat Support')),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<ChatMessage>>(
              stream: _chatStreamController.stream,
              builder: (ctx, snapshot) {
                if (!snapshot.hasData)
                  return const Center(child: CircularProgressIndicator());

                final msgs = snapshot.data!;
                return ListView.builder(
                  reverse: true,
                  itemCount: msgs.length,
                  itemBuilder: (ctx, i) {
                    final msg = msgs[i];
                    return Align(
                      alignment: msg.isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: msg.isMe
                              ? Colors.green[100]
                              : Colors.grey[300],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(msg.text),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Nhắn tin...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (val) => _sendMessage(val),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: () => _sendMessage(_controller.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
