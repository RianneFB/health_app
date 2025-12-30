import 'package:flutter/material.dart';
import 'track_your_habits.dart';

class TrackingSection extends StatelessWidget {
  const TrackingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: TrackYourHabits(
            title: "No cigarettes",
            value: "8/10",
            isCompleted: true,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: TrackYourHabits(
            title: "Run",
            value: "0 KM",
            goal: "10km per day",
            showMinus: true, // 👈 minus button only here
          ),
        ),
      ],
    );
  }
}
