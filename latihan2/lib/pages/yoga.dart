// FEBRIO RADITYA PASA - 825230120

import 'package:flutter/material.dart';

class YogaPage extends StatefulWidget {
  const YogaPage({super.key});

  @override
  State<YogaPage> createState() => _YogaPageState();
}

class _YogaPageState extends State<YogaPage> {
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
              Color(0xFFF3E5F5),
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
                color: Color(0xFF7E57C2), // ungu medium
                child: Column(
                  children: const [
                    Text(
                      "Yoga",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Find your calm and inner balance 🧘‍♀️",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Segmentasi Jenis Gerakan Yoga
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ListView(
                    children: [
                      _buildYogaCard(
                        "Morning Flow",
                        "Gentle poses to start your day.",
                        Icons.wb_sunny,
                        Colors.orangeAccent,
                        [
                          "Sun Salutation (5 min)",
                          "Mountain Pose",
                          "Forward Fold"
                        ],
                        "Yoga pagi membantu meningkatkan energi, melancarkan pernapasan, "
                            "dan menyiapkan tubuh serta pikiran untuk aktivitas harian.",
                      ),
                      _buildYogaCard(
                        "Stress Relief",
                        "Calming stretches for relaxation.",
                        Icons.spa,
                        Colors.green,
                        [
                          "Child’s Pose",
                          "Cat-Cow Stretch",
                          "Seated Forward Bend"
                        ],
                        "Rangkaian pose ini menenangkan sistem saraf, "
                            "mengurangi stres, serta meningkatkan fokus dan ketenangan batin.",
                      ),
                      _buildYogaCard(
                        "Flexibility Boost",
                        "Improve your body flexibility.",
                        Icons.accessibility_new,
                        Colors.deepPurple,
                        [
                          "Downward Dog",
                          "Pigeon Pose",
                          "Cobra Pose"
                        ],
                        "Latihan ini membantu meningkatkan fleksibilitas otot, "
                            "membuka pinggul, dan memperbaiki postur tubuh.",
                      ),
                      _buildYogaCard(
                        "Night Relaxation",
                        "Cool down before sleep.",
                        Icons.nightlight_round,
                        Colors.indigo,
                        [
                          "Legs Up the Wall",
                          "Supine Twist",
                          "Deep Breathing (5 min)"
                        ],
                        "Yoga malam mendukung kualitas tidur lebih baik, "
                            "mengurangi ketegangan otot, dan membuat tubuh lebih rileks.",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFF7E57C2), width: 2),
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
                        color: Color(0xFF7E57C2),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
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

  Widget _buildYogaCard(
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
            color: Color(0xFF4527A0), // ungu pekat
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
                      color: Colors.deepPurple, size: 20),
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
                    color: Colors.deepPurple, size: 24),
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
