import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.pink[50], // warna background lembut
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Text(
                "Malang",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 20),
              const Text(
                "25°",
                style: TextStyle(fontSize: 90, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 50),

              // Bagian ramalan cuaca
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  CuacaItem(
                    hari: "Minggu",
                    icon: Icons.wb_sunny,
                    suhu: "20°C",
                    warna: Colors.orange,
                  ),
                  CuacaItem(
                    hari: "Senin",
                    icon: Icons.cloudy_snowing,
                    suhu: "23°C",
                    warna: Colors.grey,
                  ),
                  CuacaItem(
                    hari: "Selasa",
                    icon: Icons.cloud,
                    suhu: "22°C",
                    warna: Colors.black,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CuacaItem extends StatelessWidget {
  final String hari;
  final IconData icon;
  final String suhu;
  final Color warna;

  const CuacaItem({
    super.key,
    required this.hari,
    required this.icon,
    required this.suhu,
    required this.warna,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          hari,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 8),
        Icon(icon, color: Colors.black, size: 40),
        const SizedBox(height: 8),
        Text(
          suhu,
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
