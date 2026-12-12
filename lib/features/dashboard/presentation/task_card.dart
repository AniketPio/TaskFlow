import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const TaskCard ({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
});
  @override
    Widget build(BuildContext context) {
      return Card(
        color: Colors.white,
        elevation: 1,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: backgroundColor,
            child: Icon(
              icon,
              color: iconColor,
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(subtitle),
          trailing:  const Icon(
            Icons.more_vert,
            color :Colors.grey,
          ),
        ),
      );

    }
}
