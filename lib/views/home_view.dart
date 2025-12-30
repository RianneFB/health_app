import 'package:flutter/material.dart';
import 'package:health_app/widgets/top_bar.dart';
import 'package:health_app/widgets/tracking_section.dart';
import 'package:health_app/widgets/water_intake_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              TopBar(),
              SizedBox(height: 24),
              Text(
                "Track your\nhabit",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24),
              TrackingSection(),
              SizedBox(height: 20),
              WaterIntakeCard(),
            ],
          ),
        ),
      ),
    );
  }
}
