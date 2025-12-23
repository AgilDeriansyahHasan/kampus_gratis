import 'package:flutter/material.dart';

class AssessmentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final Color color;
  final VoidCallback? onDetail;
  final VoidCallback? onDaftar;

  const AssessmentCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.color,
    this.onDetail,
    this.onDaftar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label kecil ASESMEN
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.shade600,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              "ASESMEN",
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade800,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            date,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onDetail,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.blue.shade700),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text("Detail"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onDaftar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text("Daftar"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
