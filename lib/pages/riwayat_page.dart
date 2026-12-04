import 'package:flutter/material.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final riwayat = [
      {
        'layanan': 'Pembuatan / Perubahan Kartu Keluarga',
        'petugas': 'Diperiksa Petugas KK • TTE Selesai',
        'tanggal': '20 Nov 2026',
        'status': 'Selesai (TTE)',
        'warna': const Color(0xFF43A047),
        'bg': const Color(0xFFE8F5E9),
      },
      {
        'layanan': 'Penggantian e-KTP Rusak',
        'petugas': 'Proses Verifikasi & TTE',
        'tanggal': '22 Nov 2026',
        'status': 'Proses TTE',
        'warna': const Color(0xFFF57F17),
        'bg': const Color(0xFFFFF8E1),
      },
      {
        'layanan': 'Surat Keterangan Pindah (SKPWNI)',
        'petugas': 'Pemeriksaan Kelengkapan Berkas F8',
        'tanggal': '22 Nov 2026',
        'status': 'Verifikasi',
        'warna': const Color(0xFF1E88E5),
        'bg': const Color(0xFFE3F2FD),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        title: const Text(
          'Status Permohonan',
          style: TextStyle(color: Colors.white, fontSize: 17),
        ),
        backgroundColor: const Color(0xFF43A047),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: riwayat.length,
        itemBuilder: (context, index) {
          final item = riwayat[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['layanan'] as String,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['petugas'] as String,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Tanggal: ${item['tanggal']}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: item['bg'] as Color,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    item['status'] as String,
                    style: TextStyle(
                      color: item['warna'] as Color,
                      fontWeight: FontWeight.bold,
                      fontSize: 11.5,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
