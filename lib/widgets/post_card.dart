// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String subreddit;
  final String time;
  final String views;
  final String title;
  final String username;
  final String upvotes;
  final String comments;
  final String awards;
  final String shares;
  final String? imagePath;

  const PostCard({
    super.key,
    required this.subreddit,
    required this.time,
    required this.views,
    required this.title,
    required this.username,
    required this.upvotes,
    required this.comments,
    required this.awards,
    required this.shares,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black,
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔺 Subreddit + time + views
            Row(
              children: [
                const Icon(Icons.campaign, color: Colors.white, size: 18),
                const SizedBox(width: 5),
                Text(
                  subreddit,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                Text(
                  time,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(width: 8),
                Text(
                  views,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // 🔺 Post title
            Text(
              title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),

            // 🔺 Post image (optional)
            if (imagePath != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  imagePath!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 200, // fixed height for consistency
                ),
              ),

            const SizedBox(height: 10),

            // 🔺 Interactions
            Row(
              children: [
                Icon(
                  Icons.arrow_upward,
                  color: Colors.white.withOpacity(0.8),
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(upvotes),
                const SizedBox(width: 15),
                const Icon(Icons.comment, size: 20),
                const SizedBox(width: 4),
                Text(comments),
                const SizedBox(width: 15),
                const Icon(
                  Icons.workspace_premium,
                  size: 20,
                  color: Colors.amber,
                ),
                const SizedBox(width: 4),
                Text(awards),
                const SizedBox(width: 15),
                const Icon(Icons.share, size: 20),
                const SizedBox(width: 4),
                Text(shares),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
