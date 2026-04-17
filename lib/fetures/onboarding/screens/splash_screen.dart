import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_wrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingWrapper(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [

              // 🔥 TOP ROW
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: _buildCard(color: Colors.purple.shade200),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      flex: 2,
                      child: _buildImageCard("assets/images/doc1.png"),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _buildCard(color: Colors.red.shade200),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // 🔥 MIDDLE ROW (MAIN FIX)
              Expanded(
                flex: 2,
                child: Row(
                  children: [

                    // LEFT COLUMN
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: _buildImageCard("assets/images/doc2.png"),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: _buildCard(
                              color: Colors.green.shade300,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 10),

                    // 🔥 CENTER LOGO
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF1E1B4B),
                              Color(0xFF4C1D95),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.health_and_safety,
                              color: Colors.white,
                              size: 40,
                            ),
                            SizedBox(height: 12),
                            Text(
                              "HealthPal",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // RIGHT COLUMN
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: _buildCard(
                              color: Colors.orange.shade200,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: _buildImageCard("assets/images/doc3.png"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // 🔥 BOTTOM ROW
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: _buildCard(color: Colors.brown.shade300),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: _buildImageCard("assets/images/doc4.png"),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _buildCard(color: Colors.teal.shade300),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔥 IMAGE CARD WITH DIM EFFECT
  Widget _buildImageCard(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              path,
              fit: BoxFit.cover,
            ),
          ),

          // 🔥 DIM OVERLAY
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.35),
            ),
          ),
        ],
      ),
    );
  }

  // 🎨 COLOR CARD
  Widget _buildCard({required Color color}) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
    );
  }
}