import 'package:flutter/material.dart';
import '../widgets/reddit_app_bar.dart';

class CreatePostPage extends StatelessWidget {
  const CreatePostPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: const RedditAppBar(title: "Create Post"),
      body: Center(
        child: SizedBox(
          width: width < 600 ? double.infinity : 600,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.black26,
                    hintText: "Select a community",
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "flutter",
                      child: Text("r/flutterdev"),
                    ),
                    DropdownMenuItem(value: "dart", child: Text("r/dartlang")),
                  ],
                  onChanged: (val) {},
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(
                    hintText: "Title",
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(
                    hintText: "Body text (optional)",
                    border: UnderlineInputBorder(),
                  ),
                  maxLines: 5,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
