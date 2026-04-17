import 'package:doctor_app/core/colors.dart';
import 'package:doctor_app/fetures/auth/sign_up_screen.dart';
import 'package:flutter/material.dart';


class OnboardingScreen3 extends StatelessWidget {
  final VoidCallback onNext;
  const OnboardingScreen3({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // Top Image
          Expanded(
            flex: 6,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/onboarding3.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Bottom Section
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: const [
                      SizedBox(height: 10),

                      // Title
                      Text(
                        "Thousands of Online Specialists",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      SizedBox(height: 10),

                      // Subtitle
                      Text(
                        "Explore a Vast Array of Online Medical\nSpecialists, Offering an Extensive Range of\nExpertise Tailored to Your Healthcare Needs.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      // Next Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1F2A37),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            elevation: 0,
                          ),
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => SignupScreen(),));
                          },
                          child: const Text(
                            "Next",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Dots Indicator (3rd active)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _dot(isActive: false),
                          _dot(isActive: false),
                          _dot(isActive: true),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Skip
                      const Text(
                        "Skip",
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot({required bool isActive}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 20 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFF1F2A37)
            : AppColors.textLight,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}