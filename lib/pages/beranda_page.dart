import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 36, 20, 20),
            color: const Color(0xFF1E88E5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'SIPENDUK',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Sistem Informasi Kependudukan',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                    Get.snackbar(
                      'Notifikasi',
                      'Belum ada pemberitahuan baru',
                      snackPosition: SnackPosition.TOP,
                    );
                  },
                  icon: const Icon(
                    Icons.notifications_none,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 4,
            width: double.infinity,
            color: const Color(0xFFFBC02D),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Obx(
                      () => Text(
                        'Hi, ${controller.username.value}',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.check_circle,
                      color: Color(0xFF43A047),
                      size: 18,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'NIK Terverifikasi • Layanan Masyarakat',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _menuBulat(
                      'Informasi\nLayanan',
                      Icons.info_outline,
                      const Color(0xFF1E88E5),
                      const Color(0xFFE3F2FD),
                      () => controller.changeTabIndex(1),
                    ),
                    _menuBulat(
                      'Unduh\nFormulir',
                      Icons.download_outlined,
                      const Color(0xFF43A047),
                      const Color(0xFFE8F5E9),
                      () => controller.changeTabIndex(1),
                    ),
                    _menuBulat(
                      'Permohonan\ne-KTP',
                      Icons.badge_outlined,
                      const Color(0xFF1E88E5),
                      const Color(0xFFE3F2FD),
                      () => controller.changeTabIndex(1),
                    ),
                    _menuBulat(
                      'Permohonan\nKK',
                      Icons.family_restroom_outlined,
                      const Color(0xFF43A047),
                      const Color(0xFFE8F5E9),
                      () => controller.changeTabIndex(1),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _menuBulat(
                      'Permohonan\nAkta',
                      Icons.description_outlined,
                      const Color(0xFFF57F17),
                      const Color(0xFFFFF8E1),
                      () => controller.changeTabIndex(1),
                    ),
                    _menuBulat(
                      'Surat Pindah\n(SKPWNI)',
                      Icons.swap_horiz,
                      const Color(0xFF1E88E5),
                      const Color(0xFFE3F2FD),
                      () => controller.changeTabIndex(1),
                    ),
                    _menuBulat(
                      'Unggah\nBerkas',
                      Icons.upload_file_outlined,
                      const Color(0xFFF57F17),
                      const Color(0xFFFFF8E1),
                      () => controller.changeTabIndex(1),
                    ),
                    _menuBulat(
                      'Pantau\nStatus',
                      Icons.track_changes_outlined,
                      const Color(0xFF43A047),
                      const Color(0xFFE8F5E9),
                      () => controller.changeTabIndex(2),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6F8),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8E1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'ALUR PENGAJUAN ONLINE',
                      style: TextStyle(
                        color: Color(0xFFF57F17),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Unduh formulir pendukung terlebih dahulu, lengkapi persyaratan, lalu ajukan permohonan dan pantau proses Verifikasi & TTE.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 36,
                    child: ElevatedButton(
                      onPressed: () => controller.changeTabIndex(1),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF43A047),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Ajukan Permohonan',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _menuBulat(
    String label,
    IconData icon,
    Color iconColor,
    Color bgColor,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11.5,
                color: Colors.black87,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
