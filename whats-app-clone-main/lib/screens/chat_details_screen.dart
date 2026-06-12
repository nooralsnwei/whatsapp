import 'package:flutter/material.dart';
import 'package:whats_app_clone/models/chat_data_model.dart';

class ChatDetailsScreen extends StatefulWidget {
  final ChatDataModel chatData;
  const ChatDetailsScreen({super.key, required this.chatData});

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isWriting = false; // لمراقبة حالة الكتابة
  List<String> messages = ["أهلاً بك!", "كيف حالك اليوم؟"];

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        messages.add(_controller.text);
        _controller.clear();
        _isWriting = false; // العودة لحالة الميكروفون
      });

      // رد آلي للمحاكاة
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() => messages.add("هذا رد آلي من ${widget.chatData.name}"));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C1317), // خلفية واتساب الداكنة
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        title: Row(
          children: [
            CircleAvatar(
                backgroundImage: AssetImage(widget.chatData.imagePath)),
            const SizedBox(width: 10),
            Text(widget.chatData.name,
                style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                bool isMe = index.isEven;
                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isMe
                          ? const Color(0xFF005C4B)
                          : const Color(0xFF202C33),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(messages[index],
                        style: const TextStyle(color: Colors.white)),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                        color: const Color(0xFF1F2C34),
                        borderRadius: BorderRadius.circular(30)),
                    child: TextField(
                      controller: _controller,
                      onChanged: (value) =>
                          setState(() => _isWriting = value.isNotEmpty),
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                          hintText: "مراسلة",
                          hintStyle: TextStyle(color: Colors.grey),
                          border: InputBorder.none),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFF00A884),
                  child: IconButton(
                    icon: Icon(_isWriting ? Icons.send : Icons.mic,
                        color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
