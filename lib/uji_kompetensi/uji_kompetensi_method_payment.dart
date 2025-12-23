import 'package:flutter/material.dart';

class UjiKompetensiPaymentMethodPage extends StatefulWidget {
  const UjiKompetensiPaymentMethodPage({super.key});

  @override
  State<UjiKompetensiPaymentMethodPage> createState() =>
      _UjiKompetensiPaymentMethodPageState();
}

class _UjiKompetensiPaymentMethodPageState
    extends State<UjiKompetensiPaymentMethodPage> {
  String selectedMethod = 'BCA';
  bool isVoucherSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Pembayaran Uji Kompetensi'),
        backgroundColor: Colors.blue[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SWITCH BANK / VOUCHER
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isVoucherSelected
                          ? Colors.blue[700]
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      setState(() => isVoucherSelected = false);
                    },
                    child: Text(
                      'Bank Transfer',
                      style: TextStyle(
                        color: !isVoucherSelected
                            ? Colors.white
                            : Colors.black54,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isVoucherSelected
                          ? Colors.blue[700]
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      setState(() => isVoucherSelected = true);
                    },
                    child: Text(
                      'Voucher',
                      style: TextStyle(
                        color: isVoucherSelected
                            ? Colors.white
                            : Colors.black54,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            /// KONTEN DINAMIS
            if (!isVoucherSelected)
              _buildBankTransferTab()
            else
              _buildVoucherTab(),
          ],
        ),
      ),
    );
  }

  // ==============================
  // SECTION TITLE
  Widget _buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      color: Colors.blue[50],
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ==============================
  // RADIO ITEM BANK
  Widget _buildRadioItem(String label, String imageUrl) {
    return Container(
      color: Colors.white,
      child: ListTile(
        leading: Image.network(imageUrl, height: 32, width: 32),
        title: Text(label),
        trailing: Radio<String>(
          value: label,
          groupValue: selectedMethod,
          onChanged: (value) =>
              setState(() => selectedMethod = value!),
        ),
      ),
    );
  }

  // ==============================
  // BANK TRANSFER
  Widget _buildBankTransferTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Virtual Account'),
        _buildRadioItem('BCA', 'https://via.placeholder.com/40x40?text=BCA'),
        _buildRadioItem('BRI', 'https://via.placeholder.com/40x40?text=BRI'),
        _buildRadioItem('BNI', 'https://via.placeholder.com/40x40?text=BNI'),
        _buildRadioItem(
            'Mandiri', 'https://via.placeholder.com/40x40?text=MANDIRI'),
        const SizedBox(height: 12),

        _buildSectionTitle('Dompet Digital'),
        _buildRadioItem(
            'Gopay', 'https://via.placeholder.com/40x40?text=GOPAY'),
        _buildRadioItem(
            'ShopeePay', 'https://via.placeholder.com/40x40?text=SPAY'),
        _buildRadioItem(
            'QRIS', 'https://via.placeholder.com/40x40?text=QRIS'),
        const SizedBox(height: 12),

        _buildSectionTitle('Tunai di Gerai Retail'),
        _buildRadioItem(
            'Alfamart', 'https://via.placeholder.com/40x40?text=ALFA'),
        _buildRadioItem(
            'Indomaret', 'https://via.placeholder.com/40x40?text=INDO'),
        const SizedBox(height: 30),

        Center(
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      'Metode Pembayaran: $selectedMethod'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[700],
              padding: const EdgeInsets.symmetric(
                  horizontal: 40, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Konfirmasi Pembayaran',
              style:
              TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  // ==============================
  // VOUCHER
  Widget _buildVoucherTab() {
    final TextEditingController voucherController =
    TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Punya Voucher?',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 10),

        TextField(
          controller: voucherController,
          decoration: InputDecoration(
            hintText: 'Masukkan Kode Voucher Kamu Disini',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        const SizedBox(height: 16),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              final kode = voucherController.text.trim();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    kode.isEmpty
                        ? 'Masukkan kode voucher terlebih dahulu.'
                        : 'Kode "$kode" berhasil diklaim!',
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[700],
              padding:
              const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Klaim Kode',
              style:
              TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}
