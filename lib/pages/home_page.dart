import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class RedditHomePage extends StatefulWidget {
  const RedditHomePage({super.key});

  @override
  State<RedditHomePage> createState() => _RedditHomePageState();
}

class _RedditHomePageState extends State<RedditHomePage> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {},
            ),
            const Text(
              "reddit",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const Icon(Icons.arrow_drop_down, color: Colors.white),
          ],
        ),
        actions: const [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 10),
          CircleAvatar(
            backgroundColor: Colors.grey,
            radius: 16,
            child: Icon(Icons.person, color: Colors.black),
          ),
          SizedBox(width: 10),
        ],
      ),

      // 🔹 Responsive layout
      body: width < 600
          ? ListView(
              children: const [
                PostCard(
                  subreddit: "r/pv",
                  time: "3d",
                  views: "1.4m views",
                  title: "having lunch with my friends",
                  username: "u/pvabato",
                  comments: "642",
                  upvotes: "6.1k",
                  awards: "3",
                  shares: "3.0k",
                  imagePath: "assets/pv.png",
                ),
                PostCard(
                  subreddit: "r/Ann",
                  time: "1d",
                  views: "240k views",
                  title: "feel pretty",
                  username: "u/zyl",
                  comments: "120",
                  upvotes: "3.4k",
                  awards: "5",
                  shares: "1.2k",
                  imagePath: "assets/cas.png",
                ),
                // 🔹 New Post #1
                PostCard(
                  subreddit: "r/mich",
                  time: "6h",
                  views: "52k views",
                  title: "etoh ung SinaYang moeh",
                  username: "u/badgirl",
                  comments: "220",
                  upvotes: "5.7k",
                  awards: "4",
                  shares: "680",
                  imagePath: "assets/cutams.png",
                ),
                // 🔹 New Post #2
                PostCard(
                  subreddit: "r/james",
                  time: "12h",
                  views: "89k views",
                  title: "billiards?",
                  username: "u/billiardmaster",
                  comments: "340",
                  upvotes: "7.2k",
                  awards: "6",
                  shares: "1.1k",
                  imagePath: "assets/cals.png",
                ),
                // 🔹 New Post #3
                PostCard(
                  subreddit: "r/karlo",
                  time: "2d",
                  views: "310k views",
                  title: "smileyface",
                  username: "u/luigi",
                  comments: "890",
                  upvotes: "12.4k",
                  awards: "10",
                  shares: "4.3k",
                  imagePath: "assets/cabs2.png",
                ),
              ],
            )
          : GridView.count(
              crossAxisCount: width < 1000 ? 2 : 3,
              childAspectRatio: 0.75,
              children: const [
                PostCard(
                  subreddit: "r/pv",
                  time: "3d",
                  views: "1.4m views",
                  title: "having lunch with my friends",
                  username: "u/pvabato",
                  comments: "642",
                  upvotes: "6.1k",
                  awards: "3",
                  shares: "3.0k",
                  imagePath: "assets/pv.png",
                ),
                PostCard(
                  subreddit: "r/Ann",
                  time: "1d",
                  views: "240k views",
                  title: "feel pretty",
                  username: "u/zyl",
                  comments: "120",
                  upvotes: "3.4k",
                  awards: "5",
                  shares: "1.2k",
                  imagePath: "assets/cas.png",
                ),
                PostCard(
                  subreddit: "r/mich",
                  time: "6h",
                  views: "52k views",
                  title: "etoh ung SinaYang moeh",
                  username: "u/badgirl",
                  comments: "220",
                  upvotes: "5.7k",
                  awards: "4",
                  shares: "680",
                  imagePath: "assets/cutams.png",
                ),
                PostCard(
                  subreddit: "r/james",
                  time: "12h",
                  views: "89k views",
                  title: "billiards?",
                  username: "u/billiardmaster",
                  comments: "340",
                  upvotes: "7.2k",
                  awards: "6",
                  shares: "1.1k",
                  imagePath: "assets/cals.png",
                ),
                PostCard(
                  subreddit: "r/karlo",
                  time: "2d",
                  views: "310k views",
                  title: "smileyface",
                  username: "u/luigi",
                  comments: "890",
                  upvotes: "12.4k",
                  awards: "10",
                  shares: "4.3k",
                  imagePath: "assets/cabs2.png",
                ),
              ],
            ),
    );
  }
}
