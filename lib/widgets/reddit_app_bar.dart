import 'package:flutter/material.dart';

class RedditAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const RedditAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      title: Row(
        children: [
          // Menu Button
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Menu clicked in $title")));
            },
          ),

          // Reddit Logo Text
          const Text(
            "reddit",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const Icon(Icons.arrow_drop_down, color: Colors.white),

          // Page-specific title
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 18, color: Colors.white70),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: () {},
        ),
        const CircleAvatar(
          backgroundColor: Colors.grey,
          radius: 16,
          child: Icon(Icons.person, color: Colors.black),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
