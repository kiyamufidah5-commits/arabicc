import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class ProgressBarLevel extends StatelessWidget {
  final String label;
  final int selesai, total;
  final Color color;
  const ProgressBarLevel({super.key, required this.label, required this.selesai, required this.total, required this.color});
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(bottom: 12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('$label: $selesai/$total', style: GoogleFonts.poppins(fontSize: 13)),
      const SizedBox(height: 4),
      LinearProgressIndicator(value: total == 0 ? 0 : selesai/total, backgroundColor: color.withOpacity(0.3), color: color),
    ]));
  }
}
