import 'package:flutter/material.dart';
import '../widgets/post_widget.dart';
import '../widgets/story_card.dart';

class HomeScreen extends StatelessWidget {
  final List<String> storyImages = [
    'assets/images/story.png',
    'assets/images/story1.png',
    'assets/images/story2.png',
    'assets/images/story3.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("facebook", style: TextStyle(color: Color(0xFF1877F2), fontWeight: FontWeight.bold, fontSize: 28)),
        actions: const [
          Icon(Icons.add_circle, color: Colors.black, size: 28),
          SizedBox(width: 15),
          Icon(Icons.search, color: Colors.black, size: 28),
          SizedBox(width: 15),
          Icon(Icons.messenger, color: Colors.black, size: 28),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                CircleAvatar(backgroundImage: AssetImage('assets/images/profile.png'), radius: 20),
                const SizedBox(width: 10),
                const Text("What's on your mind?"),
              ],
            ),
          ),
          const Divider(thickness: 1),
          Container(
            height: 180,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: storyImages.length,
              itemBuilder: (context, index) => StoryCard(
                imageUrl: storyImages[index],
                userName: index == 0 ? "Add Story" : "User ${index}",
              ),
            ),
          ),
          Divider(thickness: 5, color: Colors.grey[200]),
          PostWidget(),
        ],
      ),
    );
  }
}