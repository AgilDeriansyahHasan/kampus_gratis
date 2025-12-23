import 'dart:async';
import 'package:flutter/material.dart';
import 'uji_kompetensi_done_payment.dart';
// ⚠️ pastikan file & class ini sesuai

class UjiKompetensiProsesPaymentPage extends StatefulWidget {
  const UjiKompetensiProsesPaymentPage({Key? key}) : super(key: key);

  @override
  State<UjiKompetensiProsesPaymentPage> createState() =>
      _UjiKompetensiProsesPaymentPageState();
}

class _UjiKompetensiProsesPaymentPageState
    extends State<UjiKompetensiProsesPaymentPage> {
  @override
  void initState() {
    super.initState();

    /// Setelah 5 detik pindah ke halaman sukses pembayaran uji kompetensi
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
          const UjiKompetensiPaymentSuccessPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pembayaran Uji Kompetensi"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Yuk, Selesaikan Pembayaran Uji Kompetensi Kamu",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 16),

            /// BATAS PEMBAYARAN
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.yellowAccent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.access_time, color: Colors.red),
                  SizedBox(width: 8),
                  Text(
                    "Batas Akhir Pembayaran\nJumat, 16 Feb 2025 13:01 WIB",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// TOTAL
            const Text("Biaya Layanan: Rp0"),
            const Text(
              "Total: Rp150.000",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            /// VIRTUAL ACCOUNT
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "BCA Virtual Account",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "99828738723979782",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, color: Colors.blue),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                              Text("Nomor Virtual Account disalin"),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// CARA PEMBAYARAN
            const Text(
              "Cara Pembayaran:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("1. Buka aplikasi myBCA"),
            const Text("2. Pilih menu Transfer"),
            const Text("3. Pilih Virtual Account"),
            const Text("4. Masukkan nomor Virtual Account"),
            const Text("5. Periksa nominal pembayaran"),
            const Text("6. Konfirmasi dan masukkan PIN"),
            const Text("7. Transaksi berhasil"),

            const Spacer(),

            /// LOADING
            const Center(
              child: Column(
                children: [
                  CircularProgressIndicator(color: Colors.blue),
                  SizedBox(height: 10),
                  Text("Memproses pembayaran..."),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
