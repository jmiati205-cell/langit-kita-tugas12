import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

class ArtikelPage extends StatefulWidget {
  const ArtikelPage({super.key});

  @override
  State<ArtikelPage> createState() => _ArtikelPageState();
}

class _ArtikelPageState extends State<ArtikelPage> {
  String _kategori = 'Semua';

  @override
  Widget build(BuildContext context) {
    final kategori = ['Semua', ...{...daftarArtikel.map((j) => j.kategori)}];
    final hasil = _kategori == 'Semua'
        ? daftarArtikel
        : daftarArtikel.where((j) => j.kategori == _kategori).toList();
    return PageScaffold(
      title: 'Artikel Cuaca',
      subtitle: '${hasil.length} artikel',
      body: Column(
        children: [
          SizedBox(
            height: 62,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              scrollDirection: Axis.horizontal,
              itemCount: kategori.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final aktif = kategori[i] == _kategori;
                return ChoiceChip(
                  label: Text(kategori[i]),
                  selected: aktif,
                  onSelected: (_) => setState(() => _kategori = kategori[i]),
                  selectedColor: AppColors.primary,
                  backgroundColor: Colors.white,
                  showCheckmark: false,
                  labelStyle: TextStyle(
                      color: aktif ? Colors.white : AppColors.text,
                      fontSize: 12,
                      fontWeight: FontWeight.w600),
                  side: const BorderSide(color: AppColors.border),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              itemCount: hasil.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final j = hasil[i];
                return AppCard(
                  onTap: () => goTo(context, ArtikelDetailPage(artikel: j)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Pill(j.kategori, AppColors.primary),
                          const Spacer(),
                          Text('${j.tahun}',
                              style: const TextStyle(
                                  color: AppColors.textSoft, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(j.judul,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              height: 1.3)),
                      const SizedBox(height: 6),
                      Text(j.penulis,
                          style: const TextStyle(
                              color: AppColors.textSoft, fontSize: 12)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ArtikelDetailPage extends StatelessWidget {
  final Artikel artikel;
  const ArtikelDetailPage({super.key, required this.artikel});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Detail Artikel',
      subtitle: artikel.kategori,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(artikel.judul,
              style: const TextStyle(
                  fontSize: 19, fontWeight: FontWeight.w800, height: 1.3)),
          const SizedBox(height: 14),
          AppCard(
            child: Column(
              children: [
                InfoRow(Icons.person_rounded, 'Penulis', artikel.penulis),
                InfoRow(Icons.calendar_today_rounded, 'Tahun', '${artikel.tahun}'),
                InfoRow(Icons.category_rounded, 'Kategori', artikel.kategori),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionTitle('Ringkasan'),
          AppCard(
            child: Text(artikel.abstrak,
                style: const TextStyle(height: 1.7, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
