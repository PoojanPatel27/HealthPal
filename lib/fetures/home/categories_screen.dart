import 'package:flutter/material.dart';
import '../../core/colors.dart';
import '../../widgets/doctor_card.dart';

class CategoriesScreen extends StatefulWidget {
  final String? selectedCategory;

  const CategoriesScreen({super.key, this.selectedCategory});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int selectedIndex = 0;

  // ✅ FIXED CATEGORY NAMES
  final List<String> tabs = [
    "All",
    "Dentist",
    "Cardiologist",
    "Pulmonologist",
    "General",
    "Neurology",
    "Gastroenterologist",
    "Laboratory",
    "Vaccine"
  ];

  // ✅ UPDATED SPECIALTIES (MATCHING TABS)
  final List<Map<String, String>> doctors = [
    {
      "name": "Dr. David Patel",
      "specialty": "Cardiologist",
      "location": "Cardiology Center, USA",
      "rating": "5",
      "reviews": "1,872",
      "image": "assets/images/doc1.png",
    },
    {
      "name": "Dr. Jessica Turner",
      "specialty": "Pulmonologist",
      "location": "Women's Clinic, Seattle, USA",
      "rating": "4.9",
      "reviews": "127",
      "image": "assets/images/doc2.png",
    },
    {
      "name": "Dr. Michael Johnson",
      "specialty": "Neurology",
      "location": "Maple Associates, NY, USA",
      "rating": "4.7",
      "reviews": "5,323",
      "image": "assets/images/doc3.png",
    },
    {
      "name": "Dr. Emily Walker",
      "specialty": "General",
      "location": "Serenity Pediatrics Clinic",
      "rating": "5",
      "reviews": "405",
      "image": "assets/images/doc4.png",
    },
    {
      "name": "Dr. Alex Morgan",
      "specialty": "Gastroenterologist",
      "location": "Digestive Center, USA",
      "rating": "4.8",
      "reviews": "980",
      "image": "assets/images/doc1.png",
    },
    {
      "name": "Dr. Sarah Lee",
      "specialty": "Laboratory",
      "location": "Lab Center, USA",
      "rating": "4.6",
      "reviews": "300",
      "image": "assets/images/doc2.png",
    },
    {
      "name": "Dr. John Smith",
      "specialty": "Vaccine",
      "location": "City Health Center",
      "rating": "4.5",
      "reviews": "210",
      "image": "assets/images/doc3.png",
    },
  ];

  // ✅ FILTER LOGIC
  List<Map<String, String>> get filteredDoctors {
    if (selectedIndex == 0) return doctors;

    String selectedCategory = tabs[selectedIndex].toLowerCase().trim();

    return doctors.where((doc) {
      return doc["specialty"]!
          .toLowerCase()
          .trim()
          .contains(selectedCategory);
    }).toList();
  }

  @override
  void initState() {
    super.initState();

    if (widget.selectedCategory != null) {
      int index = tabs.indexWhere((e) =>
      e.toLowerCase() ==
          widget.selectedCategory!.toLowerCase());

      if (index != -1) {
        selectedIndex = index;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // 🔹 Header
            Row(
              children: [
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back_ios, size: 18),
                ),
                const SizedBox(width: 10),
                const Text(
                  "All Doctors",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // 🔹 Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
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
            ),

            const SizedBox(height: 12),

            // 🔥 CATEGORY CHIPS
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: tabs.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedIndex = index);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF1F2A37)
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        tabs[index],
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : AppColors.textPrimary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // 🔹 Count Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("${filteredDoctors.length} founds",
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  const Text("Default ⇅",
                      style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🔥 DOCTOR LIST
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filteredDoctors.length,
                itemBuilder: (context, index) {
                  final doc = filteredDoctors[index];

                  return DoctorCard(
                    name: doc["name"]!,
                    specialty: doc["specialty"]!,
                    location: doc["location"]!,
                    rating: doc["rating"]!,
                    reviews: doc["reviews"]!,
                    image: doc["image"]!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}