import 'package:flutter/material.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool isLoading = false;

  final List<Map<String, dynamic>> messages = [
    {"isUser": false, "message": "👋 Hello! I'm your AI Career Assistant. How can I help you today?"}
  ];

  Future<void> sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({"isUser": true, "message": text});
      isLoading = true;
    });

    _messageController.clear();
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      messages.add({"isUser": false, "message": "This is a sample AI response. Connect AIService with Groq API to get real responses."});
      isLoading = false;
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget buildMessage(Map<String, dynamic> message) {
    final bool isUser = message["isUser"];
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 300),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(message["message"], style: TextStyle(color: isUser ? Colors.white : Colors.black)),
      ),
    );
  }

  Widget quickPrompt(String prompt) {
    return ActionChip(
      label: Text(prompt),
      onPressed: () {
        _messageController.text = prompt;
        sendMessage();
      },
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Career Assistant"), centerTitle: true),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.blue.shade50,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                quickPrompt("Find Flutter jobs"),
                quickPrompt("Improve my resume"),
                quickPrompt("Interview questions"),
                quickPrompt("Salary prediction"),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) => buildMessage(messages[index]),
            ),
          ),
          if (isLoading) const Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator()),
          SafeArea(
            child: Container(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: "Ask AI anything...",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  FloatingActionButton(mini: true, onPressed: sendMessage, child: const Icon(Icons.send)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
