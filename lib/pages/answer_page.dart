import 'package:flutter/material.dart';
import '../widgets/reddit_app_bar.dart';

class AnswersPage extends StatelessWidget {
  const AnswersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: const RedditAppBar(title: "Answers"),
      body: Center(
        child: SizedBox(
          width: width < 600 ? double.infinity : 600,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Ask a question",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[900],
                    hintText: "Ask a question",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Wrap(
                  spacing: 8,
                  children: const [
                    Chip(label: Text("gaming news")),
                    Chip(label: Text("finance podcasts")),
                    Chip(label: Text("dungeon master tips")),
                    Chip(label: Text("how to deal with anxiety")),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
