import 'package:flutter/material.dart';

import '../../../core/colors.dart';


class OnboardingScreen1 extends StatelessWidget {
  final VoidCallback onNext;
  const OnboardingScreen1({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [

          // 🔝 TOP IMAGE (FULL WIDTH)
          Expanded(
            flex: 6,
            child: SizedBox(
              width: double.infinity,
              child: Image.asset(
                "assets/images/onboarding3.png",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔽 BOTTOM CONTENT
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [

                  // TITLE
                  const Text(
                    "Meet Doctors Online",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // SUBTITLE
                  const Text(
                    "Connect with Specialized Doctors Online for\nConvenient and Comprehensive Medical\nConsultations.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const Spacer(),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1F2A37), // dark blue/black
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      onPressed: onNext,
                      child: const Text(
                        "Next",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // DOT INDICATOR
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _dot(isActive: true),
                      _dot(),
                      _dot(),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // SKIP
                  const Text(
                    "Skip",
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot({bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: isActive ? 16 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF1F2A37) : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}