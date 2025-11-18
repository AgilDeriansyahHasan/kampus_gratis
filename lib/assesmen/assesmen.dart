import 'package:flutter/material.dart';
import 'tab_daftar.dart';
import 'tab_penilaian.dart';
import 'tab_selesai.dart';
import 'tab_terjadwal.dart';

class AssessmentPage extends StatelessWidget {
  const AssessmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // jumlah tab
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Drill, Asesmen, Uji Kompetensi"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: "Daftar"),
              Tab(text: "Terjadwal"),
              Tab(text: "Penilaian"),
              Tab(text: "Selesai"),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            DaftarTab(),
            TerjadwalTab(),
            PenilaianTab(),
            SelesaiTab(),
          ],
        ),
      ),
    );
  }
}
