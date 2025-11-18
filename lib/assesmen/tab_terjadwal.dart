import 'package:flutter/material.dart';
import 'asessment_card.dart';

class TerjadwalTab extends StatelessWidget {
  const TerjadwalTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Terjadwal",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          AssessmentCard(
            title: "Akuntansi dan Laporan Keuangan",
            subtitle: "Manajemen Bisnis dan Keuangan\nJordi Abdi, S.E., M.Bhr.",
            date: "12 Juli 2024  •  10:00 WIB",
            color: Colors.blue.shade100,
            buttonText: "Lihat Jadwal",
          ),
        ],
      ),
    );
  }
}
