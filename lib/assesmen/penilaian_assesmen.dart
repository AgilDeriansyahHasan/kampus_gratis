import 'package:flutter/material.dart';

class PenilaianAssesmenPage extends StatelessWidget {
  const PenilaianAssesmenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        title: const Text(
          "Penilaian Asesmen",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: AssesmenTab(), // tampil langsung tanpa tab
      ),
    );
  }
}

// ============================================================
//  TAMPILAN ASESMEN
// ============================================================
class AssesmenTab extends StatelessWidget {
  const AssesmenTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        cardStatus(),
        const SizedBox(height: 20),

        const Text(
          "Penilaian Pengajar",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        cardPenilaian(),

        const SizedBox(height: 20),

        // ==============================
        // TOMBOL KEMBALI KE BERANDA
        // ==============================
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1976D2),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text(
              "Kembali ke Beranda",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // CARD STATUS PENYERAHAN
  // ============================================================
  Widget cardStatus() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: boxStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Status Penyerahan",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          rowInfo("Tenggat Waktu", "Rabu, 19 November 2025, 19.00 WIB"),
          rowInfo("Status Asesmen", "Sudah Mengumpulkan"),
          rowInfo("Link Berkas Asesmen", "https://example.com/..."),
          rowInfo("Status Penilaian", "Belum Dinilai"),
          rowInfo("Nama Siswa Asesmen", "Rizky Pratama"),
          rowInfo("Sisa Waktu Pengumpulan", "2 Hari 3 Jam, 20 Menit"),
          rowInfo("Kode Asesmen", "BKY012"),
        ],
      ),
    );
  }

  // ============================================================
  // CARD PENILAIAN
  // ============================================================
  Widget cardPenilaian() {
    final items = [
      ["Kemampuan untuk mengembangkan solusi analitis kreatif", "3"],
      ["Kemampuan untuk mengikuti arahan instruktur", "1"],
      ["Kemampuan dalam merancang dan mengevaluasi strategi", "1"],
      ["Tingkat pemahaman terhadap materi asesmen", "2"],
      ["Kejelasan suara, intonasi, dan penyampaian presentasi", "3"],
    ];

    return Container(
      decoration: boxStyle(),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(4),
          1: FlexColumnWidth(1),
        },
        border: TableBorder.all(color: Colors.grey),
        children: [
          TableRow(
            decoration: BoxDecoration(color: Colors.blue.shade50),
            children: const [
              Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  "Kriteria",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  "Nilai",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          ...items.map((e) => TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(e[0]),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(e[1], textAlign: TextAlign.center),
              ),
            ],
          )),
        ],
      ),
    );
  }

  // ============================================================
  // REUSABLES
  // ============================================================
  Widget rowInfo(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(title)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration boxStyle() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 6,
        offset: const Offset(0, 3),
      )
    ],
  );
}
