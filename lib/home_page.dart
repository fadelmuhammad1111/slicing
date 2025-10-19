import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:booking/duration_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String formatPrice(int value) {
    return "Rp ${value.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => "${m[1]}.",
    )}/hour";
  }

  final List<Map<String, dynamic>> courts = [
    {
      "name": "Futsal Court A",
      "description": "Indoor • Air Conditioned",
      "image": "images/bola.png",
      "rating": 4.8,
      "price": 50000,
    },
    {
      "name": "Basketball Court B",
      "description": "Outdoor • Premium Floor",
      "image": "images/basket.png",
      "rating": 4.7,
      "price": 75000,
    },
    {
      "name": "Badminton Court C",
      "description": "Indoor • Wooden Floor",
      "image": "images/badminton.png",
      "rating": 4.9,
      "price": 45000,
    },
    {
      "name": "Tennis Court D",
      "description": "Outdoor • Hard Surface",
      "image": "images/tennis.png",
      "rating": 4.6,
      "price": 80000,
    },
    {
      "name": "Volleyball Court E",
      "description": "Indoor • Synthetic Floor",
      "image": "images/volley.png",
      "rating": 4.5,
      "price": 60000,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Text(
          'Sports Courts',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: courts.length,
          itemBuilder: (context, index) {
            final court = courts[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: Colors.white,
              elevation: 10,
              shadowColor: Colors.black.withOpacity(0.9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Gambar
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(
                      court["image"],
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title + Rating
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              court["name"],
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.orange, size: 18),
                                Text(
                                  court["rating"].toString(),
                                  style: GoogleFonts.poppins(),
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          court["description"],
                          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              formatPrice(court["price"]),
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                 Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DurationPage(court: court),
                                  ),
                                );
                              },
                              child: Text(
                                "Select",
                                style: GoogleFonts.poppins(color: Colors.white),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
