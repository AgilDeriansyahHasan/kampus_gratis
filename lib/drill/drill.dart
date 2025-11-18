import 'package:flutter/material.dart';
import '../assesmen/assesmen.dart';
import 'drill_payment_method.dart';

class DrillPage extends StatefulWidget {
  const DrillPage({super.key});

  @override
  State<DrillPage> createState() => _DrillPageState();
}

class _DrillPageState extends State<DrillPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          'Drill, Asesmen, Uji Kompetensi',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Drill'),
            Tab(text: 'Asesmen'),
            Tab(text: 'Uji Kompetensi'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDrillTab(context),    // TAB 1
          const AssessmentPage(),     // TAB 2 (SUDAH DIISI)
          const Center(               // TAB 3
            child: Text('Halaman Uji Kompetensi'),
          ),
        ],
      ),
    );
  }

  // ================================
  //    DRILL TAB (TAB PERTAMA)
  // ================================

  Widget _buildDrillTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tentang Drill Box
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(12),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tentang Drill',
                    style:
                    TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                SizedBox(height: 6),
                Text(
                  'Drill bertujuan untuk memastikan karyawan dapat bekerja '
                      'dengan efisien, aman, dan efektif dalam situasi nyata. '
                      'Berikut adalah beberapa karakteristik dan tujuan drill '
                      'dalam dunia kerja.',
                  style: TextStyle(fontSize: 13, color: Colors.black87),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Ditugaskan
          const Text('Ditugaskan',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 8),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const DrillPaymentMethodPage()),
              );
            },
            child: _buildTaskCard(
              title: 'Drill Akademis',
              subtitle: 'Belum Mengerjakan',
              subtitleColor: Colors.red,
              icon: Icons.description_outlined,
              showCheck: false,
            ),
          ),

          const SizedBox(height: 20),

          // Selesai Mengerjakan
          const Text('Selesai Mengerjakan',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 8),

          _buildTaskCard(
            title: 'Drill Keterampilan Profesional',
            subtitle: 'Selesai 19/02/2025 16:01',
            subtitleColor: Colors.green,
            icon: Icons.description_outlined,
            showCheck: true,
          ),
        ],
      ),
    );
  }

  // ================================
  //     COMPONENT CARD DRILL
  // ================================

  Widget _buildTaskCard({
    required String title,
    required String subtitle,
    required Color subtitleColor,
    required IconData icon,
    required bool showCheck,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.redAccent),
          const SizedBox(width: 12),

          // Title & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: subtitleColor, fontSize: 12),
                ),
              ],
            ),
          ),

          // Checkmark jika selesai
          if (showCheck)
            const Icon(Icons.check_circle, color: Colors.green, size: 24),
        ],
      ),
    );
  }
}
