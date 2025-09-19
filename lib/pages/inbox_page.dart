import 'package:flutter/material.dart';
import '../widgets/reddit_app_bar.dart';

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: const RedditAppBar(title: "Inbox"),
      body: Center(
        child: SizedBox(
          width: width < 600
              ? double.infinity
              : 600, // 🔹 Centered on wide screens
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: const [
              ListTile(
                leading: Icon(Icons.work, color: Colors.green),
                title: Text("r/Jerriel"),
                subtitle: Text("im too handsome"),
              ),
              ListTile(
                leading: Icon(Icons.emoji_events, color: Colors.amber),
                title: Text("Achievement unlocked!"),
                subtitle: Text("Check out your newest achievement"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
