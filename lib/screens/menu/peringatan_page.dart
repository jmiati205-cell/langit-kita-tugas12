import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

class PeringatanPage extends StatelessWidget {
  const PeringatanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Peringatan Dini',
      subtitle: '${daftarPeringatan.length} peringatan terbaru',
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: daftarPeringatan.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final p = daftarPeringatan[i];
          final warna = warnaKategori(p.kategori);
          return AppCard(
            onTap: () => goTo(context, PeringatanDetailPage(p: p)),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 64,
                  decoration: BoxDecoration(
                      color: warna, borderRadius: BorderRadius.circular(99)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Pill(p.kategori, warna),
                        const SizedBox(width: 8),
                        Text(p.tanggal,
                            style: const TextStyle(
                                color: AppColors.textSoft, fontSize: 11)),
                      ]),
                      const SizedBox(height: 8),
                      Text(p.judul,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded,
                    color: AppColors.textSoft),
              ],
            ),
          );
        },
      ),
    );
  }
}

class PeringatanDetailPage extends StatelessWidget {
  final Peringatan p;
  const PeringatanDetailPage({super.key, required this.p});

  @override
  Widget build(BuildContext context) {
    final warna = warnaKategori(p.kategori);
    return PageScaffold(
      title: 'Detail Peringatan',
      subtitle: p.kategori,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(children: [
            Pill(p.kategori, warna),
            const SizedBox(width: 10),
            const Icon(Icons.calendar_today_rounded,
                size: 13, color: AppColors.textSoft),
            const SizedBox(width: 4),
            Text(p.tanggal,
                style:
                    const TextStyle(color: AppColors.textSoft, fontSize: 12)),
          ]),
          const SizedBox(height: 14),
          Text(p.judul,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w800, height: 1.3)),
          const SizedBox(height: 18),
          AppCard(
            child: Text(p.isi, style: const TextStyle(height: 1.7, fontSize: 14)),
          ),
          const SizedBox(height: 16),
          Row(children: const [
            Icon(Icons.account_balance_rounded,
                size: 16, color: AppColors.textSoft),
            SizedBox(width: 6),
            Text('Pusat Informasi Cuaca',
                style: TextStyle(color: AppColors.textSoft, fontSize: 12)),
          ]),
        ],
      ),
    );
  }
}
