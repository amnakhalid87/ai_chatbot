import 'package:chatbot_app/screens/chat_screen.dart';
import 'package:chatbot_app/screens/imagechat_screen.dart';
import 'package:chatbot_app/widgets/category_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController searchController = TextEditingController();
  @override
  void dispose() {
    searchController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          top: 40,
          left: 20,
          right: 20,
          bottom: 20,
        ),
        child: Column(
          children: [
            Row(
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Chat',
                        style: GoogleFonts.gravitasOne(
                          color: Colors.white,
                          fontSize: 28,
                        ),
                      ),
                      TextSpan(
                        text: 'Bot',
                        style: GoogleFonts.gravitasOne(
                          color: Colors.amber,
                          fontSize: 28,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Image.asset('assets/hi.png', height: 50, width: 50),
              ],
            ),

            SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.message_outlined, color: Colors.white60, size: 22),
                SizedBox(width: 8),
                Text(
                  'New Chat ...',
                  style: GoogleFonts.lato(color: Colors.white, fontSize: 16),
                ),
              ],
            ),

            SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              height: MediaQuery.of(context).size.height * 0.20,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: searchController,
                    style: GoogleFonts.lato(color: Colors.white, fontSize: 16),
                    decoration: InputDecoration(
                      hintText: 'Ask me anything...',
                      hintStyle: GoogleFonts.lato(
                        color: Colors.white54,
                        fontSize: 16,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height: 35,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ChatScreen(hintText: searchController.text),
                              ),
                            );
                          },
                          icon: Icon(Icons.send, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    CategoryCard(
                      icon: Icons.psychology,
                      title: 'What is AI? ',
                      iconColor: Colors.purple,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ChatScreen(hintText: 'What is AI?'),
                          ),
                        );
                      },
                    ),
                    CategoryCard(
                      icon: Icons.emoji_emotions,
                      title: 'Tell me a Joke!',
                      iconColor: Colors.orange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ChatScreen(hintText: 'Tell me a Joke!'),
                          ),
                        );
                      },
                    ),
                    CategoryCard(
                      icon: Icons.wallpaper,
                      title: 'Generate AI Images ✨',
                      iconColor: Colors.pink,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ImagechatScreen(),
                          ),
                        );
                      },
                    ),
                    CategoryCard(
                      icon: Icons.cloud,
                      title: 'How does climate change work?',
                      iconColor: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(
                              hintText: 'How does climate change work?',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
