import 'package:flutter/material.dart';

class UjiKompetensiPaymentPage extends StatelessWidget {
  final String nama;
  final String harga;

  const UjiKompetensiPaymentPage({
    super.key,
    required this.nama,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pembayaran"),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: Center(
        child: Text(
          "Bayar untuk $nama\nTotal: $harga",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
