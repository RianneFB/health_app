import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TrackYourHabits extends StatelessWidget {
  final String title;
  final String value;
  final String? goal;
  final bool isCompleted;
  final bool showMinus;

  const TrackYourHabits({
    super.key,
    required this.title,
    required this.value,
    this.goal,
    this.isCompleted = false,
    this.showMinus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 170,
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),

          const Spacer(),

          Text(
            value,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Goal text (hidden when null)
          Visibility(
            visible: goal != null,
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                goal ?? "",
                style: const TextStyle(color: Colors.grey),
              ),
            ),
          ),

          const Spacer(),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Minus button (only visible for Run)
              Visibility(
                visible: showMinus,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.grey.shade800,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),

              // Plus / Check button (always visible)
              CircleAvatar(
                radius: 18,
                backgroundColor:
                    isCompleted ? Colors.greenAccent : Colors.yellowAccent,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    isCompleted ? Iconsax.tick_circle : Icons.add,
                    size: 18,
                    color: Colors.black,
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
