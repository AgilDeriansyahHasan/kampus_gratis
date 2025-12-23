import 'package:flutter/material.dart';
import 'uji_kompetensi_method_payment.dart';
import 'uji_kompetensi_proses_payment_page.dart'; // <<< WAJIB IMPORT

class PembayaranUjiKompetensiPage extends StatelessWidget {
  const PembayaranUjiKompetensiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: const Text("Pembayaran Uji Kompetensi"),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            cardUjiKompetensiInfo(),
            const SizedBox(height: 20),
            cardMetodePembayaran(context),
            const SizedBox(height: 20),
            cardVoucher(),
            const SizedBox(height: 20),
            cardTotalBayar(context),
          ],
        ),
      ),
    );
  }

  // ==============================
  // CARD INFO UJI KOMPETENSI
  Widget cardUjiKompetensiInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: boxStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Uji Kompetensi",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          infoRow(Icons.timer, "Durasi : 1 Jam"),
          infoRow(Icons.video_call, "Via : Zoom Meeting"),
          infoRow(Icons.calendar_today, "Tanggal : 03 November 2025"),
          infoRow(Icons.access_time, "Waktu : 19:00 - 20:00"),

          const SizedBox(height: 12),

          costRow("Biaya Uji Kompetensi", "Rp50.000"),
          costRow("Biaya Layanan", "Rp10.000"),

          const Divider(height: 20),

          costRow("Total", "Rp60.000", bold: true),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blue),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget costRow(String title, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              fontSize: bold ? 15 : 14,
            ),
          ),
        ],
      ),
    );
  }

  // ==============================
  // METODE PEMBAYARAN
  Widget cardMetodePembayaran(BuildContext context) {
    return Container(
      decoration: boxStyle(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Pilih Metode Pembayaran",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 14),

          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const UjiKompetensiPaymentMethodPage(),
                ),
              );
            },
            child: Row(
              children: [
                Image.asset("assets/bca.png", width: 40),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    "BCA Virtual Account",
                    style: TextStyle(fontSize: 15),
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          )
        ],
      ),
    );
  }

  // ==============================
  // VOUCHER
  Widget cardVoucher() {
    return Container(
      decoration: boxStyle(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Punya Voucher?",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),

          TextField(
            decoration: InputDecoration(
              hintText: "Masukkan Kode Voucher Kamu Disini",
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          )
        ],
      ),
    );
  }

  // ==============================
  // TOTAL BAYAR + TOMBOL BAYAR
  Widget cardTotalBayar(BuildContext context) {
    return Container(
      decoration: boxStyle(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Total Bayar", style: TextStyle(fontSize: 16)),
              Text(
                "Rp 60.000",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1976D2),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              // 🔥 PINDAH KE PROSES PEMBAYARAN UJI KOMPETENSI
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const UjiKompetensiProsesPaymentPage(),
                  ),
                );
              },

              child: const Text(
                "Bayar",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==============================
  BoxDecoration boxStyle() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 6,
        offset: const Offset(0, 3),
      ),
    ],
  );
}
