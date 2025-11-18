import 'package:flutter/material.dart';
import 'asessment_card.dart';

class DaftarTab extends StatelessWidget {
  const DaftarTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Daftar Asesmen",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          AssessmentCard(
            title: "Akuntansi dan Laporan Keuangan",
            subtitle: "Manajemen Bisnis dan Keuangan\nJordi Abdi, S.E., M.Bhr.",
            date: "12 Juli 2024",
            color: Colors.green.shade100,
            buttonText: "Daftar",
          ),
          const SizedBox(height: 16),

          AssessmentCard(
            title: "Berpikir Kritis dan Analitis",
            subtitle: "Pengembangan Keterampilan\nRizal Pratama, M.Md., Ph.d",
            date: "12 Juli 2024",
            color: Colors.yellow.shade100,
            buttonText: "Daftar",
          ),
        ],
      ),
    );
  }
}
