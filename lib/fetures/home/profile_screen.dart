import 'package:doctor_app/widgets/profile_item.dart';
import 'package:flutter/material.dart';
import '../../core/colors.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // 🔹 Title
            const Text(
              "Profile",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 Profile Image
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  height: 120,
                  width: 120,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.inputFill,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      "assets/images/doc1.png", // replace with user image
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF1F2A37),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, size: 16, color: Colors.white),
                )
              ],
            ),

            const SizedBox(height: 15),

            // 🔹 Name
            const Text(
              "Daniel Martinez",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 4),

            // 🔹 Phone
            const Text(
              "+123 856479683",
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 Menu List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  ProfileItem(
                    icon: Icons.person_outline,
                    title: "Edit Profile",
                  ),
                  ProfileItem(
                    icon: Icons.favorite_border,
                    title: "Favorite",
                  ),
                  ProfileItem(
                    icon: Icons.notifications_none,
                    title: "Notifications",
                  ),
                  ProfileItem(
                    icon: Icons.settings,
                    title: "Settings",
                  ),
                  ProfileItem(
                    icon: Icons.help_outline,
                    title: "Help and Support",
                  ),
                  ProfileItem(
                    icon: Icons.privacy_tip_outlined,
                    title: "Terms and Conditions",
                  ),
                  ProfileItem(
                    icon: Icons.logout,
                    title: "Log Out",
                    isLogout: true,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}