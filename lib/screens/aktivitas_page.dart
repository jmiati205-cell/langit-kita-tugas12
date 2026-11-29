import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../widgets/common.dart';

/// Timeline riwayat aktivitas mahasiswa
class AktivitasPage extends StatelessWidget {
  const AktivitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Aktivitas',
      subtitle: 'Riwayat kegiatan cuaca Anda',
      showBack: false,
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: daftarAktivitas.length,
        itemBuilder: (_, i) {
          final a = daftarAktivitas[i];
          final terakhir = i == daftarAktivitas.length - 1;
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 44,
                  child: Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: a.warna,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: Icon(a.ikon, color: Colors.white, size: 18),
                      ),
                      if (!terakhir)
                        Expanded(
                          child: Container(width: 2, color: AppColors.border),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: AppCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.judul,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                          const SizedBox(height: 2),
                          Text(a.deskripsi,
                              style: const TextStyle(
                                  color: AppColors.textSoft, fontSize: 12)),
                          const SizedBox(height: 6),
                          Text(a.waktu,
                              style: TextStyle(
                                  color: a.warna,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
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
