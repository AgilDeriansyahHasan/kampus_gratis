import 'package:flutter/material.dart';
import 'penilaian_assesmen.dart';

class DetailAssesmenPage extends StatelessWidget {
  const DetailAssesmenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Detail Asesmen",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: DetailBody(),
      ),
    );
  }
}

// ====================================================================
//  BODY DETAIL
// ====================================================================

class DetailBody extends StatelessWidget {
  const DetailBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // CARD INFORMASI DASAR
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Asesmen Kewirausahaan",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),
              Text(
                "Pengajar\nRizky Pratama, S.E., M.Btm.",
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 12),
              Text(
                "Kode Asesmen\nKAS1234",
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        _sectionCard(
          title: "Deskripsi",
          content:
          "Kasus konflik di tempat kerja dalam tim anda. Terdapat konflik antara dua anggota tim yaitu John dan Dimas. Anda sebagai pemimpin harus memberikan komunikasi yang baik dalam meredakan konflik dan memberikan solusi.",
        ),

        const SizedBox(height: 16),

        _sectionCard(
          title: "Aturan Pengumpulan Tugas Asesmen",
          content:
          "1. Tugas asesmen harus diunggah sebelum batas waktu.\n2. Berikan penjelasan secara jelas dan terstruktur.\n3. Lampirkan file beserta link video apabila diperlukan.\n4. File dikumpulkan dalam format PDF.",
        ),

        const SizedBox(height: 16),

        // DEADLINE
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pengumpulan Tugas",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text("Batas Pengumpulan :", style: TextStyle(fontSize: 13)),
              SizedBox(height: 4),
              Text(
                "✦ 21 Maret 2025 — 23:59 WIB",
                style:
                TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text("Nama Siswa :", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Sesuai Login"),
            ],
          ),
        ),

        const SizedBox(height: 16),

        _uploadSection(),
        const SizedBox(height: 16),

        _linkVideoSection(),
        const SizedBox(height: 16),

        _nilaiDiriSection(),
        const SizedBox(height: 20),

        // BUTTON KUMPULKAN
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: const Color(0xFF1976D2),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PenilaianAssesmenPage(),
                ),
              );
            },
            child: const Text(
              "Kumpulkan",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  // ====================================================================
  // REUSABLE CARD
  // ====================================================================
  static Widget _sectionCard({required String title, required String content}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  // ====================================================================
  // UPLOAD FILE
  // ====================================================================
  static Widget _uploadSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Upload File Pengumpulan Tugas",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: "file_Asesmen.pdf",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: const Text("Upload", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ====================================================================
  // LINK VIDEO
  // ====================================================================
  static Widget _linkVideoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Link Video Asesmen",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: "https://youtube.com/xxxxxx",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }

  // ====================================================================
  // NILAI DIRI SENDIRI
  // ====================================================================
  static Widget _nilaiDiriSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Berikan Nilai Untuk Diri Anda Sendiri",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "100",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }
}
