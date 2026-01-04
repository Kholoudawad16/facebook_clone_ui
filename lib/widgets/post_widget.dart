import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage('assets/images/profile.png'),
          ),
          title: const Text("Route", style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Row(
            children: [
              Text("8h • "),
              Icon(Icons.public, size: 14, color: Colors.grey),
            ],
          ),
          trailing: const Icon(Icons.more_horiz),
        ),
        Image.asset(
          'assets/images/route.png',
          width: double.infinity,
          height: 350,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            height: 200,
            color: Colors.grey[300],
            child: const Center(child: Text("Missing: assets/images/route.png")),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _PostActionButton(icon: Icons.thumb_up_alt_outlined, label: "Like"),
              _PostActionButton(icon: Icons.mode_comment_outlined, label: "Comment"),
              _PostActionButton(icon: Icons.share_outlined, label: "Share"),
            ],
          ),
        ),
        Divider(thickness: 5, color: Colors.grey[200]),
      ],
    );
  }
}

class _PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PostActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[700], size: 20),
        const SizedBox(width: 5),
        Text(label, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500)),
      ],
    );
  }
}