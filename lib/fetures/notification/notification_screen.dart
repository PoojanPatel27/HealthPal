import 'package:flutter/material.dart';
import '../../core/colors.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 10),

              // 🔹 Header
              Row(
                children: [
                  const Icon(Icons.arrow_back_ios, size: 18),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      "Notification",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.inputFill,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "1 New",
                      style: TextStyle(fontSize: 12),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 List
              Expanded(
                child: ListView(
                  children: [
                    _sectionHeader("TODAY"),
                    _notificationItem(
                      color: Colors.green.shade100,
                      icon: Icons.calendar_today,
                      title: "Appointment Success",
                      subtitle:
                      "You have successfully booked your appointment with Dr. Emily Walker.",
                      time: "1h",
                    ),
                    _notificationItem(
                      color: Colors.red.shade100,
                      icon: Icons.calendar_today,
                      title: "Appointment Cancelled",
                      subtitle:
                      "You have successfully cancelled your appointment with Dr. David Patel.",
                      time: "2h",
                    ),
                    _notificationItem(
                      color: Colors.grey.shade200,
                      icon: Icons.calendar_today,
                      title: "Scheduled Changed",
                      subtitle:
                      "You have successfully changes your appointment with Dr. Jesica Turner.",
                      time: "8h",
                    ),

                    const SizedBox(height: 20),

                    _sectionHeader("YESTERDAY"),
                    _notificationItem(
                      color: Colors.green.shade100,
                      icon: Icons.calendar_today,
                      title: "Appointment success",
                      subtitle:
                      "You have successfully booked your appointment with Dr. David Patel.",
                      time: "1d",
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Section Header
  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500)),
          const Text(
            "Mark all as read",
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Notification Item
  Widget _notificationItem({
    required Color color,
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Circle
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20),
          ),

          const SizedBox(width: 12),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}