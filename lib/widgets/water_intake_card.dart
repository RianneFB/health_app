import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WaterIntakeCard extends StatelessWidget {
  const WaterIntakeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 170,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 33, 33, 33),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Icon(
            Iconsax.drop, 
            size: 40, 
            color: Color.fromARGB(255, 52, 105, 196)
          ),
          const SizedBox(
            width: 16
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                "Water",
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold
                ),
              ),
              Text(
                "4 / 8 glasses",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey.shade800,
                child: IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 10),
              CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: IconButton(
                  icon: const Icon(
                    Icons.add, 
                    color: Colors.black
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
