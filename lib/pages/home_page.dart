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
    final width = MediaQuery.of(context).size.width; // 📏 get screen width

    return Scaffold(
      // 🔺 AppBar
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Row(
          children: [
            // 🔺 Menu Button
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {},
            ),

            // 🔺 Reddit Logo Text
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
      ),

      // 🔺 Body (responsive with MediaQuery)
      body: width < 600
          // 📱 Mobile → normal ListView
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
              ],
            )
          // 🖥️ Tablet/Desktop → grid-style layout
          : GridView.count(
              crossAxisCount: width < 1000
                  ? 2
                  : 3, // 2 cols tablet, 3 cols desktop
              childAspectRatio: 0.75, // controls card height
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
              ],
            ),
    );
  }
}
