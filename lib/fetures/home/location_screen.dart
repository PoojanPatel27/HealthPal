import 'package:flutter/material.dart';
import '../../core/colors.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ✅ FULL SCREEN MAP
          Positioned.fill(
            child: Image.asset(
              "assets/images/map.png",
              fit: BoxFit.cover,
            ),
          ),

          // ✅ SEARCH BAR
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Search Doctor, Hospital",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          // ✅ MAP PINS
          Positioned(
            top: 200,
            left: 80,
            child: _pin("assets/images/doc1.png"),
          ),
          Positioned(
            top: 150,
            right: 80,
            child: _pin("assets/images/doc2.png"),
          ),

          // ✅ BOTTOM CARDS (FIXED)
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 200,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return _card();
                },
                separatorBuilder: (_, __) =>
                const SizedBox(width: 12),
                itemCount: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 PIN
  Widget _pin(String image) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        radius: 16,
        backgroundImage: AssetImage(image),
      ),
    );
  }

  // 🔹 CARD
  Widget _card() {
    return Container(
      width: 240,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Image.asset(
            "assets/images/hospital.png",
            height: 100,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 10),
          const Text("Sunrise Health Clinic"),
        ],
      ),
    );
  }
}