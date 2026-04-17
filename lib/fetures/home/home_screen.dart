import 'package:doctor_app/fetures/notification/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_svg/svg.dart';
import '../../core/colors.dart';
import 'categories_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<String> banners = [
    "assets/images/onboarding1.png",
    "assets/images/onboarding2.png",
    "assets/images/onboarding3.png",
  ];

  final List<Map<String, dynamic>> categories = [
    {"title": "Dentist", "color": Color(0xFFF4B6B6),
      "icon": SvgPicture.asset("assets/images/dentist.svg")
    },
    {"title": "Cardiologist", "color": Color(0xFFB6E0C7), "icon": SvgPicture.asset("assets/images/cardio.svg")},
    {"title": "Pulmonologist", "color": Color(0xFFF8C9A6), "icon": SvgPicture.asset("assets/images/pulmono.svg")},
    {"title": "General", "color": Color(0xFFD6C6F2), "icon": SvgPicture.asset("assets/images/general.svg")},
    {"title": "Neurology", "color": Color(0xFFAEDAD4), "icon": SvgPicture.asset("assets/images/neurology.svg")},
    {"title": "Gastroenterologist.", "color": Color(0xFF3E2C6D), "icon": SvgPicture.asset("assets/images/gastroen.svg")},
    {"title": "Laboratory", "color": Color(0xFFE7C4C4), "icon": SvgPicture.asset("assets/images/laboratory.svg")},
    {"title": "Vaccine", "color": Color(0xFFB6D8F2), "icon": SvgPicture.asset("assets/images/vaccine.svg")},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // 🔹 Location + Notification
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Location",
                        style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 16),
                        SizedBox(width: 4),
                        Text("Seattle, USA", style: TextStyle(fontWeight: FontWeight.w600)),
                        Icon(Icons.keyboard_arrow_down),
                      ],
                    )
                  ],
                ),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.inputFill,
                  child: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationScreen(),));
                      },
                      child: Icon(Icons.notifications_none)),
                )
              ],
            ),

            const SizedBox(height: 15),

            // 🔹 Search
            TextField(
              decoration: InputDecoration(
                hintText: "Search doctor...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 Slider
            CarouselSlider(
              items: banners.map((image) {
                return Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage(image),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                height: 150,
                autoPlay: true,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() => currentIndex = index);
                },
              ),
            ),

            const SizedBox(height: 10),

            // 🔹 Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                banners.length,
                    (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: currentIndex == index ? 20 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? const Color(0xFF1F2A37)
                        : AppColors.textLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Categories
          _sectionHeader(
            "Categories",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoriesScreen(),
                ),
              );
            },
          ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final item = categories[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoriesScreen(
                          selectedCategory: item["title"],
                        ),
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: item["color"],
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(child: item["icon"]),
                      ),
                      const SizedBox(height: 6),

                      Expanded(   // 👈 ADD THIS
                        child: Text(
                          item["title"],
                          style: const TextStyle(fontSize: 11),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      )
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // 🔹 Nearby
            _sectionHeader("Nearby Medical Centers"),
            const SizedBox(height: 10),

            SizedBox(
              height: 170,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Container(
                    width: 200,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 100,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(16)),
                            image: const DecorationImage(
                              image: AssetImage("assets/images/hospital.png"),
                              fit: BoxFit.cover,
                            ),
                          ), 
                        ),
                        const SizedBox(height: 8),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            "Sunrise Health Clinic",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemCount: 2,
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, {VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600)),
        GestureDetector(
          onTap: onTap,
          child: const Text(
            "See All",
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }
}