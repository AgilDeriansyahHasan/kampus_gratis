import 'package:flutter/material.dart';
import 'asessment_card.dart';

class PenilaianTab extends StatelessWidget {
  const PenilaianTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Penilaian",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          AssessmentCard(
            title: "Akuntansi dan Laporan Keuangan",
            subtitle: "Manajemen Bisnis dan Keuangan\nJordi Abdi, S.E., M.Bhr.",
            date: "Menunggu penilaian",
            color: Colors.green.shade100,
            buttonText: "Lihat Detail",
          ),
        ],
      ),
    );
  }
}
