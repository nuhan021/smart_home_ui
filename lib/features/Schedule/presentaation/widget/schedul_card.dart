import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SchedulCard extends StatelessWidget {
  const SchedulCard({required this.title, required this.subtitle, required this.pinKey, required this.onValue, required this.offValue, super.key});

  final String title;
  final String subtitle;
  final String pinKey;
  final String onValue;
  final String offValue;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 3,
      child: Container(
        width: double.infinity,
        height: 100,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
          border: Border.all(color: Colors.black.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            // on off time
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.ubuntu(fontSize: 19, fontWeight: FontWeight.w500, color: Colors.grey)),
                Text(subtitle, style: GoogleFonts.ubuntu(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.grey)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
