import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/answer_page.dart';
import 'pages/chat_page.dart';
import 'pages/create_post.dart';
import 'pages/inbox_page.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    RedditHomePage(),
    AnswersPage(),
    CreatePostPage(),
    ChatPage(),
    InboxPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        if (width < 600) {
          return Scaffold(
            body: _pages[_selectedIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.black,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.question_answer),
                  label: "Answers",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.add_box),
                  label: "Create",
                ),
                BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.inbox),
                  label: "Inbox",
                ),
              ],
            ),
          );
        }

        if (width < 1000) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  backgroundColor: Colors.black,
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _onItemTapped,
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text("Home"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.question_answer),
                      label: Text("Answers"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.add_box),
                      label: Text("Create"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.chat),
                      label: Text("Chat"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.inbox),
                      label: Text("Inbox"),
                    ),
                  ],
                ),
                Expanded(child: _pages[_selectedIndex]),
              ],
            ),
          );
        }

        return Scaffold(
          body: Row(
            children: [
              // Sidebar
              Container(
                width: 220,
                color: Colors.black,
                child: NavigationRail(
                  backgroundColor: Colors.black,
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _onItemTapped,
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text("Home"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.question_answer),
                      label: Text("Answers"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.add_box),
                      label: Text("Create"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.chat),
                      label: Text("Chat"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.inbox),
                      label: Text("Inbox"),
                    ),
                  ],
                ),
              ),

              // Main content
              Expanded(flex: 3, child: _pages[_selectedIndex]),

              // Right panel
              Container(
                width: 300,
                color: Colors.grey[900],
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Trending",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Expanded(
                      child: Center(
                        child: Text(
                          "Trending posts here",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
