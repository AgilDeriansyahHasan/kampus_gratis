import 'package:flutter/material.dart';
import 'asessment_card.dart';

class SelesaiTab extends StatelessWidget {
  const SelesaiTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Selesai Mengerjakan",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          AssessmentCard(
            title: "Investasi Berdampak",
            subtitle: "Manajemen Bisnis dan Keuangan\nIqis Pratama, M.Md., Ph.d",
            date: "Selesai pada 12 Juli 2024",
            color: Colors.purple.shade100,
            buttonText: "Cek Hasil",
          ),
        ],
      ),
    );
  }
}
