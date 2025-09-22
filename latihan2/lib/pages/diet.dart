// FEBRIO RADITYA PASA - 825230120

import 'package:flutter/material.dart';

class DietPlanPage extends StatefulWidget {
  const DietPlanPage({super.key});

  @override
  State<DietPlanPage> createState() => _DietPlanPageState();
}

class _DietPlanPageState extends State<DietPlanPage> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE8F5E9),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24),
                color: const Color(0xFF43A047),
                child: Column(
                  children: const [
                    Text(
                      "Diet Plan",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Healthy meals for your perfect day 🍏",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // List isi makanan
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ListView(
                    children: [
                      _buildMealCard(
                        "Breakfast",
                        "Oatmeal, fruits, and green tea.",
                        Icons.free_breakfast,
                        Colors.orange,
                        [
                          "Oatmeal dengan susu almond",
                          "Potongan apel & pisang",
                          "Segelas green tea"
                        ],
                        "Sarapan ini kaya akan serat dari oatmeal yang membantu menjaga pencernaan tetap sehat. "
                            "Buah segar memberikan vitamin dan antioksidan penting, sedangkan teh hijau mengandung katekin "
                            "yang mendukung metabolisme dan memberi energi tanpa berlebihan.",
                      ),
                      _buildMealCard(
                        "Lunch",
                        "Grilled chicken, quinoa, and salad.",
                        Icons.lunch_dining,
                        Colors.redAccent,
                        [
                          "Ayam panggang",
                          "Quinoa rebus",
                          "Salad sayuran segar"
                        ],
                        "Menu makan siang ini tinggi protein untuk menjaga massa otot dari ayam panggang, "
                            "karbohidrat kompleks dari quinoa untuk energi tahan lama, serta vitamin & mineral "
                            "dari sayuran segar yang mendukung daya tahan tubuh.",
                      ),
                      _buildMealCard(
                        "Snack",
                        "Nuts, yogurt, and dark chocolate.",
                        Icons.emoji_food_beverage,
                        Colors.amber,
                        [
                          "Segenggam kacang almond",
                          "Greek yogurt plain",
                          "Sedikit dark chocolate"
                        ],
                        "Camilan sehat yang memberikan kombinasi lemak baik dari almond, "
                            "probiotik dari yogurt untuk kesehatan usus, serta flavonoid dari dark chocolate "
                            "yang baik untuk kesehatan jantung dan suasana hati.",
                      ),
                      _buildMealCard(
                        "Dinner",
                        "Salmon, vegetables, and sweet potatoes.",
                        Icons.dinner_dining,
                        Colors.blueAccent,
                        [
                          "Salmon panggang",
                          "Brokoli kukus & wortel",
                          "Ubi manis rebus"
                        ],
                        "Makan malam ringan namun padat nutrisi: salmon kaya omega-3 untuk kesehatan otak & jantung, "
                            "sayuran hijau penuh dengan serat dan vitamin, sementara ubi manis sebagai sumber "
                            "karbohidrat kompleks yang rendah indeks glikemik.",
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Tombol Generate
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A047),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 4,
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("✨ New diet plan generated!"),
                            ),
                          );
                        },
                        child: const Text(
                          "Generate New Plan",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: Color(0xFF43A047), width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Back to Home",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF43A047),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),

      // Navbar bagian bawah
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "Today",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Tomorrow",
          ),
        ],
      ),
    );
  }

  Widget _buildMealCard(
      String title,
      String description,
      IconData iconData,
      Color color,
      List<String> details,
      String infoText,
      ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 6,
      shadowColor: Colors.black26,
      child: ExpansionTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(iconData, size: 28, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E7D32),
          ),
        ),
        subtitle: Text(
          description,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
        children: [
          ...details.map(
                (item) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  const Icon(Icons.check_circle,
                      color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 24, thickness: 1, indent: 16, endIndent: 16),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline,
                    color: Colors.blueGrey, size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    infoText,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
