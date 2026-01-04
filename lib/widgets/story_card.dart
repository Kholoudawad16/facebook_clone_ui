import 'package:flutter/material.dart';

class StoryCard extends StatelessWidget {
  final String imageUrl;
  final String userName;

  const StoryCard({required this.imageUrl, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(image: AssetImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 5, left: 5,
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.blue,
              child: CircleAvatar(radius: 13, backgroundImage: AssetImage('assets/images/profile.png')),
            ),
          ),
          Positioned(
            bottom: 5, left: 5,
            child: Text(userName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}