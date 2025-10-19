import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:booking/home_page.dart';

class ReceiptPage extends StatelessWidget {
  final Map<String, dynamic> court;

  const ReceiptPage({super.key, required this.court});

  String formatPrice(int value) {
    return "Rp. ${value.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => "${m[1]}.")}";
  }

  @override
  Widget build(BuildContext context) {
  final String name = court["name"] ?? "Court";
  final String location = court["location"] ?? "Unknown location";
  final int pricePerHour = court["pricePerHour"] ?? court["basePrice"] ?? 0;
  final int duration = court["duration"] ?? 1;
  final int serviceFee = court["serviceFee"] ?? 0;
  final int subtotal = court["subtotal"] ?? (pricePerHour * duration);
  final int total = court["totalPrice"] ?? (subtotal + serviceFee);
  final String paymentMethod = court["paymentMethod"] ?? "Not specified";

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              Container(
                height: 80,
                width: 80,
                decoration: const BoxDecoration(
                  color: Color(0xffF5F5F5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.black, size: 40),
              ),
              const SizedBox(height: 24),
              Text(
                "Booking Successful",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Your court has been reserved successfully",
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 27),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xffF9F9F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Booking Details",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    buildDetailRow("Court Name", name),
                    buildDetailRow("Location", location),
                    buildDetailRow("Duration", "$duration Hours"),
                    buildDetailRow("Payment Method", paymentMethod),
                    const Divider(height: 20, color: Colors.black54),
                    buildDetailRow("Price per Hour", formatPrice(pricePerHour)),
                    buildDetailRow("Subtotal", formatPrice(subtotal)),
                    buildDetailRow("Service Fee", formatPrice(serviceFee)),
                    const Divider(height: 20, color: Colors.black54),
                    buildDetailRow("Total", formatPrice(total)),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              ElevatedButton.icon(
                onPressed: () {
                },
                icon: const Icon(Icons.download, color: Colors.white),
                label: Text(
                  "Download Receipt",
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.home, color: Colors.black),
                label: Text(
                  "Back to Home",
                  style: GoogleFonts.poppins(color: Colors.black),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffF5F5F5),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}