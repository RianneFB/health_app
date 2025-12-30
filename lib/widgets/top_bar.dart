import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage("assets/profile.jpg"),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Good morning,", style: TextStyle(color: Colors.grey)),
            Text(
              "Rianne Fobissie Blese",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Iconsax.notification),
        ),
      ],
    );
  }
}
