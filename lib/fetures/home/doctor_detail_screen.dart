import 'package:doctor_app/fetures/home/book_appointment_screen.dart';
import 'package:flutter/material.dart';
import '../../core/colors.dart';


class DoctorDetailScreen extends StatelessWidget {
  final String name;
  final String specialty;
  final String location;
  final String image;

  const DoctorDetailScreen({
    super.key,
    required this.name,
    required this.specialty,
    required this.location,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // 🔥 Bottom Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
        child: SizedBox(
          height: 55,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1F2A37),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => BookAppointmentScreen()));
            },
            child: const Text(
              "Book Appointment",
              style: TextStyle(fontSize: 16,color: Colors.white),
            ),
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // 🔹 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios, size: 18),
                  ),
                  const Text(
                    "Doctor Details",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const Icon(Icons.favorite_border),
                ],
              ),

              const SizedBox(height: 20),

              // 🔥 Doctor Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Row(
                  children: [
                    // Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        image,
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 14)),

                          const SizedBox(height: 4),

                          Text(
                            specialty,
                            style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary),
                          ),

                          const SizedBox(height: 6),

                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 14,
                                  color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  location,
                                  style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 Stats Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _StatItem(
                      icon: Icons.people, value: "2,000+", label: "patients"),
                  _StatItem(
                      icon: Icons.work, value: "10+", label: "experience"),
                  _StatItem(icon: Icons.star, value: "5", label: "rating"),
                  _StatItem(
                      icon: Icons.reviews, value: "1,872", label: "reviews"),
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 About
              const Text(
                "About me",
                style:
                TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),

              const SizedBox(height: 6),

              const Text(
                "Dr. David Patel, a dedicated cardiologist, brings a wealth of experience to Golden Gate Cardiology Center in Golden Gate, CA.",
                style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 1.5),
              ),

              const SizedBox(height: 4),

              const Text(
                "View more",
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 20),

              // 🔹 Working Time
              const Text(
                "Working Time",
                style:
                TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),

              const SizedBox(height: 6),

              const Text(
                "Monday-Friday, 08.00 AM-18.00 PM",
                style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary),
              ),

              const SizedBox(height: 20),

              // 🔹 Reviews Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Reviews",
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // 🔥 Review Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundImage:
                      AssetImage("assets/images/doc2.png"),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Emily Anderson",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13)),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Text("5.0",
                                  style: TextStyle(fontSize: 12)),
                              SizedBox(width: 4),
                              Icon(Icons.star,
                                  size: 14, color: Colors.orange),
                              Icon(Icons.star,
                                  size: 14, color: Colors.orange),
                              Icon(Icons.star,
                                  size: 14, color: Colors.orange),
                              Icon(Icons.star,
                                  size: 14, color: Colors.orange),
                              Icon(Icons.star,
                                  size: 14, color: Colors.orange),
                            ],
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Dr. Patel is a true professional who genuinely cares about his patients.",
                            style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔥 Stat Widget (clean & reusable)
class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: const BoxDecoration(
            color: AppColors.inputFill,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20),
        ),
        const SizedBox(height: 6),
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 13)),
        Text(label,
            style: const TextStyle(
                fontSize: 11, color: AppColors.textSecondary)),
      ],
    );
  }
}