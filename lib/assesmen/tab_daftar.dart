import 'package:flutter/material.dart';
import 'assesment_card.dart';
import 'detail_assesmen.dart';
import 'pembayaran_assesmen.dart'; // ⬅️ TAMBAHKAN INI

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

          // CARD 1
          AssessmentCard(
            title: "Akuntansi dan Laporan Keuangan",
            subtitle: "Manajemen Bisnis dan Keuangan\nJordi Abdi, S.E., M.Bhr.",
            date: "12 Juli 2024",
            color: Colors.green.shade100,
            onDetail: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DetailAssesmenPage()));
            },
            onDaftar: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PembayaranAssesmenPage(), // ⬅️ INI TUJUANNYA
                ),
              );
            },
          ),

          const SizedBox(height: 16),

          // CARD 2
          AssessmentCard(
            title: "Berpikir Kritis dan Analitis",
            subtitle: "Pengembangan Keterampilan\nRizal Pratama, M.Md., Ph.D",
            date: "12 Juli 2024",
            color: Colors.yellow.shade100,
            onDetail: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DetailAssesmenPage()));
            },
            onDaftar: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PembayaranAssesmenPage(), // ⬅️ SAMA DI SINI
                ),
              );
            },
          ),

          const SizedBox(height: 16),

          // CARD 3
          AssessmentCard(
            title: "Investasi Berdampak",
            subtitle: "Manajemen Bisnis dan Keuangan\nRafi Pradana, M.Econ.",
            date: "12 Juli 2024",
            color: Colors.green.shade100,
            onDetail: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DetailAssesmenPage()));
            },
            onDaftar: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PembayaranAssesmenPage(), // ⬅️ DAN DI SINI
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
