// FEBRIO RADITYA PASA - 825230120

import 'package:flutter/material.dart';

class MedicalPage extends StatefulWidget {
  const MedicalPage({super.key});

  @override
  State<MedicalPage> createState() => _MedicalPageState();
}

class _MedicalPageState extends State<MedicalPage> {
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
              Color(0xFFFFEBEE),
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
                color: const Color(0xFFD32F2F),
                child: Column(
                  children: const [
                    Text(
                      "Medical Tips",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Daily advice for your health ❤️",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Segmentasi Tips Kesehatan
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ListView(
                    children: [
                      _buildTipCard(
                        "Hydration",
                        "Drink at least 8 glasses of water daily.",
                        Icons.local_drink,
                        Colors.blue,
                        [
                          "Mencegah dehidrasi",
                          "Menjaga energi & konsentrasi",
                          "Mendukung metabolisme tubuh"
                        ],
                        "Air sangat penting untuk semua fungsi tubuh. "
                            "Kekurangan cairan bisa menyebabkan kelelahan, pusing, dan penurunan performa tubuh.",
                      ),
                      _buildTipCard(
                        "Sleep",
                        "Get 7–9 hours of quality sleep.",
                        Icons.bedtime,
                        Colors.indigo,
                        [
                          "Tidur cukup untuk pemulihan",
                          "Meningkatkan daya ingat",
                          "Mendukung imunitas tubuh"
                        ],
                        "Tidur adalah waktu tubuh memperbaiki jaringan dan menyegarkan pikiran. "
                            "Kurang tidur meningkatkan risiko penyakit jantung dan stres.",
                      ),
                      _buildTipCard(
                        "Hand Hygiene",
                        "Wash your hands regularly.",
                        Icons.clean_hands,
                        Colors.green,
                        [
                          "Cuci tangan 20 detik dengan sabun",
                          "Gunakan hand sanitizer bila perlu",
                          "Kurangi risiko infeksi"
                        ],
                        "Mencuci tangan adalah langkah paling sederhana untuk mencegah penyebaran kuman dan virus. "
                            "Kebiasaan ini dapat mengurangi risiko flu dan penyakit menular lainnya.",
                      ),
                      _buildTipCard(
                        "Check-up",
                        "Have regular health check-ups.",
                        Icons.medical_services,
                        Colors.deepOrange,
                        [
                          "Pemeriksaan tekanan darah",
                          "Cek kolesterol & gula darah",
                          "Konsultasi kesehatan rutin"
                        ],
                        "Pemeriksaan medis rutin membantu deteksi dini penyakit, "
                            "sehingga dapat ditangani sebelum berkembang lebih parah.",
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
                      side: const BorderSide(color: Color(0xFFD32F2F), width: 2),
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
                        color: Color(0xFFD32F2F),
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

  Widget _buildTipCard(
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
            color: Color(0xFFC62828), // merah tua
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
                      color: Colors.redAccent, size: 20),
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
