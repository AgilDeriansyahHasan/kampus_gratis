import 'package:flutter/material.dart';
import 'uji_kompetensi_schedule.dart';

class DaftarUjiKompetensiPage extends StatefulWidget {
  const DaftarUjiKompetensiPage({super.key});

  @override
  State<DaftarUjiKompetensiPage> createState() =>
      _DaftarUjiKompetensiPageState();
}

class _DaftarUjiKompetensiPageState
    extends State<DaftarUjiKompetensiPage> {
  int selectedTab = 0; // 0=Daftar, 1=Berlangsung, 2=Selesai

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        centerTitle: true,
        title: const Text(
          'Uji Kompetensi',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          // TAB BAR
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              children: [
                buildTab('Daftar', 0),
                const SizedBox(width: 20),
                buildTab('Berlangsung', 1),
                const SizedBox(width: 20),
                buildTab('Selesai', 2),
              ],
            ),
          ),

          // SEARCH BAR
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Cari Uji Kompetensi',
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
              ),
            ),
          ),

          // CONTENT
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: buildContent(context),
            ),
          ),
        ],
      ),
    );
  }

  // ===== TAB ITEM =====
  Widget buildTab(String text, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Text(
        text,
        style: TextStyle(
          fontWeight:
          selectedTab == index ? FontWeight.bold : FontWeight.normal,
          color: selectedTab == index
              ? const Color(0xFF1976D2)
              : Colors.black,
        ),
      ),
    );
  }

  // ===== CONTENT SESUAI TAB =====
  List<Widget> buildContent(BuildContext context) {
    if (selectedTab == 0) {
      // DAFTAR
      return [
        buildCard(
          context,
          title: 'Desain Grafis Muda',
          mentor: 'Owen Ramadansyah',
          discount: '50%',
          harga: 'Rp 250.000',
          hargaCoret: 'Rp 300.000',
          mode: CardMode.daftar,
        ),
        const SizedBox(height: 16),
        buildCard(
          context,
          title: 'Network Desainer',
          mentor: 'Owen Ramadansyah',
          discount: '60%',
          harga: 'Rp 250.000',
          hargaCoret: 'Rp 300.000',
          mode: CardMode.daftar,
        ),
      ];
    } else if (selectedTab == 1) {
      // BERLANGSUNG
      return [
        buildCard(
          context,
          title: 'Desain Grafis Muda',
          mentor: 'Owen Ramadansyah',
          discount: '50%',
          harga: 'Rp 250.000',
          hargaCoret: 'Rp 300.000',
          mode: CardMode.berlangsung,
        ),
      ];
    } else {
      // SELESAI
      return [
        buildCard(
          context,
          title: 'Network Desainer',
          mentor: 'Owen Ramadansyah',
          discount: '60%',
          harga: 'Rp 250.000',
          hargaCoret: 'Rp 300.000',
          mode: CardMode.selesai,
        ),
      ];
    }
  }

  // ===== CARD =====
  Widget buildCard(
      BuildContext context, {
        required String title,
        required String mentor,
        required String discount,
        required String harga,
        required String hargaCoret,
        required CardMode mode,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.asset(
              'assets/assesmen.jpg',
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TAG
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE79B),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Uji Kompetensi',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                const SizedBox(height: 10),

                // HARGA
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEE5D5D),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        discount,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      harga,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFEE5D5D)),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      hargaCoret,
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  mentor,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 14),

                buildButton(context, mode),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== BUTTON SESUAI MODE =====
  Widget buildButton(BuildContext context, CardMode mode) {
    if (mode == CardMode.berlangsung) {
      return Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Batalkan'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              child: const Text('Lihat Jadwal'),
            ),
          ),
        ],
      );
    }

    if (mode == CardMode.selesai) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1976D2),
          ),
          child: const Text('Lihat Hasil'),
        ),
      );
    }

    // DEFAULT (DAFTAR)
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1976D2),
            ),
            child: const Text('Detail'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const UjiKompetensiSchedulePage(),
                ),
              );
            },
            child: const Text('Daftar Sekarang'),
          ),
        ),
      ],
    );
  }
}

// ===== ENUM MODE =====
enum CardMode { daftar, berlangsung, selesai }
