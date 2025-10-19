import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart'; // Make sure to add `qr_flutter: ^4.0.0` to your pubspec.yaml
import 'receipt_page.dart';

class QRISPaymentPage extends StatelessWidget {
  final Map<String, dynamic> court;
  final int duration;
  final int total;

  const QRISPaymentPage({
    super.key,
    required this.court,
    required this.duration,
    required this.total,
  });

  String formatPrice(int value) {
    return "Rp ${value.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => "${m[1]}.",
        )}";
  }

  @override
  Widget build(BuildContext context) {
    // QR data can be replaced with a real string from your backend
    String qrData = "PAYMENT|${court["name"]}|${duration}HOURS|$total";

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("QRIS Payment",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text("Payment Amount",
                style: GoogleFonts.poppins(
                    fontSize: 14, color: Colors.grey[600])),
            const SizedBox(height: 4),
            Text(formatPrice(total),
                style: GoogleFonts.poppins(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),

            /// QR CODE
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5))
                  ],
                ),
                child: QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 200.0,
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 24),

            Text("Scan to Pay",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(
              "Open your mobile banking or e-wallet app\nand scan the QR code above to complete your payment",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),

            const Spacer(),

            /// BUTTON I HAVE PAID
            ElevatedButton(
              onPressed: () {
                // Prepare the data for the receipt page
                final bookingDetails = {
                  ...court,
                  'duration': duration,
                  'totalPrice': total,
                  'paymentMethod': 'QRIS',
                  // Ensure other necessary fields like 'serviceFee' are in the base 'court' map
                  // or provide them here. The ReceiptPage has fallbacks.
                };

                // Navigate to ReceiptPage and clear the navigation stack
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReceiptPage(court: bookingDetails),
                  ),
                  (route) => false, // This removes all previous routes
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text("I Have Paid",
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),

            /// Share & Save dummy (optional)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share, color: Colors.grey[600], size: 20),
                const SizedBox(width: 8),
                Text("Share",
                    style: GoogleFonts.poppins(color: Colors.grey[600])),
                const SizedBox(width: 24),
                Icon(Icons.download, color: Colors.grey[600], size: 20),
                const SizedBox(width: 8),
                Text("Save",
                    style: GoogleFonts.poppins(color: Colors.grey[600])),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
