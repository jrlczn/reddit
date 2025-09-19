import 'package:flutter/material.dart';
import '../widgets/reddit_app_bar.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: const RedditAppBar(title: "Chat"),
      body: Center(
        child: SizedBox(
          width: width < 600 ? double.infinity : 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.chat, size: 100, color: Colors.grey),
              const SizedBox(height: 20),
              const Text(
                "Welcome to chat!",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Chat with other Redditors about your favorite topics.",
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                child: const Text("Explore Channels"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
