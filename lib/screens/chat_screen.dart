import 'package:chatbot_app/models/message_model.dart';
import 'package:chatbot_app/services/api_Service.dart';
import 'package:chatbot_app/widgets/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatScreen extends StatefulWidget {
  final String hintText;
  const ChatScreen({super.key, required this.hintText});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final List<ChatMessage> messages = [];
  final ApiService apiService = ApiService();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    searchController.text = widget.hintText;
  }

  Future<void> sendMessage() async {
    String userMessage = searchController.text.trim();
    if (userMessage.isEmpty || isLoading) return;

    searchController.clear();
    setState(() {
      isLoading = true;
      messages.add(
        ChatMessage(isUser: true, text: userMessage, time: DateTime.now()),
      );
    });

    _scrollToBottom();

    try {
      final responseText = await apiService.sendMessage(userMessage);

      setState(() {
        isLoading = false;
        messages.add(
          ChatMessage(isUser: false, text: responseText, time: DateTime.now()),
        );
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        messages.add(
          ChatMessage(
            isUser: false,
            text: "Error: ${e.toString()}",
            time: DateTime.now(),
          ),
        );
      });
    }

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.grey.shade900,
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Chat',
                style: GoogleFonts.gravitasOne(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
              TextSpan(
                text: 'Bot',
                style: GoogleFonts.gravitasOne(
                  color: Colors.amber,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: messages.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.chat_outlined,
                            size: 80,
                            color: Colors.white30,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Start a conversation',
                            style: GoogleFonts.lato(
                              color: Colors.white60,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        return ChatBubble(
                          message: msg.text,
                          isUser: msg.isUser,
                          time: msg.time,
                        );
                      },
                    ),
            ),
            if (isLoading)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(Colors.amber),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text('Typing...', style: TextStyle(color: Colors.white60)),
                  ],
                ),
              ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey.shade800),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      enabled: !isLoading,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Ask me anything...',
                        hintStyle: TextStyle(
                          color: Colors.white60,
                          fontSize: 14,
                        ),
                        fillColor: Colors.grey.shade700,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Material(
                    color: isLoading ? Colors.grey : Colors.amber.shade600,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      onTap: isLoading ? null : sendMessage,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        height: 40,
                        width: 40,
                        alignment: Alignment.center,
                        child: Icon(Icons.send, color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
