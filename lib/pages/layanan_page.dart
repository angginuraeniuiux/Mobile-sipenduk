import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LayananPage extends StatelessWidget {
  const LayananPage({super.key});

  @override
  Widget build(BuildContext context) {
    final daftar = [
      {
        'judul': 'Pembuatan / Penggantian e-KTP',
        'syarat':
            'Syarat: KK terbaru, KTP lama / Surat Kehilangan / Surat Kuasa.',
        'formulir': 'Formulir F-1.02',
      },
      {
        'judul': 'Pembuatan / Perubahan Kartu Keluarga (KK)',
        'syarat': 'Syarat: Buku Nikah / Akta Kelahiran / Dokumen pendukung KK.',
        'formulir': 'Formulir F-1.01',
      },
      {
        'judul': 'Penerbitan Akta Kelahiran / Kematian',
        'syarat': 'Syarat: Surat Keterangan Lahir/Kematian, KTP saksi, KK.',
        'formulir': 'Formulir F-2.01',
      },
      {
        'judul': 'Surat Keterangan Pindah (SKPWNI)',
        'syarat': 'Syarat: KTP pemohon, KK asli, dan kelengkapan berkas F8.',
        'formulir': 'Formulir F-1.03 & F8',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        title: const Text(
          'Layanan & Formulir',
          style: TextStyle(color: Colors.white, fontSize: 17),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftar.length,
        itemBuilder: (context, index) {
          final item = daftar[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['judul']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item['syarat']!,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Get.snackbar(
                            'Unduh Formulir',
                            'Mengunduh ${item['formulir']}...',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                        icon: const Icon(Icons.download, size: 16),
                        label: Text(
                          item['formulir']!,
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF1E88E5),
                          side: const BorderSide(color: Color(0xFF1E88E5)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.snackbar(
                            'Pengajuan Layanan',
                            'Membuka form permohonan & unggah berkas ${item['judul']}',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: const Color(0xFF43A047),
                            colorText: Colors.white,
                          );
                        },
                        icon: const Icon(
                          Icons.upload_file,
                          size: 16,
                          color: Colors.white,
                        ),
                        label: const Text(
                          'Ajukan',
                          style: TextStyle(fontSize: 11.5, color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A047),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
