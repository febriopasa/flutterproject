// FEBRIO RADITYA PASA - 825230120

import 'package:flutter/material.dart';

class ExercisePage extends StatefulWidget {
  const ExercisePage({super.key});

  @override
  State<ExercisePage> createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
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
              Color(0xFFE3F2FD),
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
                color: const Color(0xFF1E88E5),
                child: Column(
                  children: const [
                    Text(
                      "Exercises",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Workouts to keep you active 💪",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // List latihan
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ListView(
                    children: [
                      _buildExerciseCard(
                        "Morning Warm-up",
                        "Light stretches and mobility.",
                        Icons.self_improvement,
                        Colors.deepOrange,
                        [
                          "5 min full-body stretching",
                          "Neck & shoulder mobility",
                          "Hip opener stretches"
                        ],
                        "Pemanasan ringan membantu melancarkan aliran darah, "
                            "mencegah cedera, dan menyiapkan tubuh untuk aktivitas fisik berikutnya.",
                      ),
                      _buildExerciseCard(
                        "Cardio",
                        "Jogging and jump rope.",
                        Icons.directions_run,
                        Colors.redAccent,
                        [
                          "15 min jogging",
                          "100 jump ropes",
                          "Burpees (3x10)"
                        ],
                        "Latihan kardio ini meningkatkan kesehatan jantung, "
                            "membakar kalori, serta meningkatkan stamina dan daya tahan tubuh.",
                      ),
                      _buildExerciseCard(
                        "Strength",
                        "Bodyweight and dumbbell training.",
                        Icons.fitness_center,
                        Colors.green,
                        [
                          "Push-up (3x15)",
                          "Squat (3x20)",
                          "Dumbbell curls (3x12)"
                        ],
                        "Latihan kekuatan melatih otot utama tubuh, "
                            "meningkatkan kepadatan tulang, serta mempercepat metabolisme.",
                      ),
                      _buildExerciseCard(
                        "Cool Down",
                        "Relaxing yoga poses.",
                        Icons.spa,
                        Colors.purple,
                        [
                          "Child’s pose",
                          "Cat-cow stretch",
                          "Deep breathing (5 min)"
                        ],
                        "Pendinginan membantu menurunkan detak jantung secara bertahap, "
                            "mengurangi ketegangan otot, dan mempercepat pemulihan tubuh.",
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Tombol Generate + Back
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E88E5),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 4,
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("🔥 New exercise plan generated!"),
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
                          side: const BorderSide(color: Color(0xFF1E88E5), width: 2),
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
                            color: Color(0xFF1E88E5),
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

  Widget _buildExerciseCard(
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
            color: Color(0xFF1565C0),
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
                      color: Colors.blue, size: 20),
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
