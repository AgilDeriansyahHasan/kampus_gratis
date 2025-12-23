import 'package:flutter/material.dart';
import 'tab_daftar.dart';
import 'tab_penilaian.dart';
import 'tab_selesai.dart';
import 'tab_terjadwal.dart';

class AssessmentPage extends StatefulWidget {
  const AssessmentPage({super.key});

  @override
  State<AssessmentPage> createState() => _AssessmentPageState();
}

class _AssessmentPageState extends State<AssessmentPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> _titles = [
    "Daftar",
    "Terjadwal",
    "Penilaian",
    "Selesai",
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {}); // update title ketika tab berubah
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_tabController.index]),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: "Daftar"),
            Tab(text: "Terjadwal"),
            Tab(text: "Penilaian"),
            Tab(text: "Selesai"),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: const [
          DaftarTab(),
          TerjadwalTab(),
          PenilaianTab(),
          SelesaiTab(),
        ],
      ),
    );
  }
}
