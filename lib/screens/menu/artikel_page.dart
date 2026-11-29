import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

/// Menu Artikel (padanan "Jurnal"):
/// pencarian + filter kategori yang bekerja bersamaan.
class ArtikelPage extends StatefulWidget {
  const ArtikelPage({super.key});

  @override
  State<ArtikelPage> createState() => _ArtikelPageState();
}

class _ArtikelPageState extends State<ArtikelPage> {
  final _cari = TextEditingController();
  String _kategori = 'Semua';
  String _kataKunci = '';

  @override
  void dispose() {
    _cari.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kategori = ['Semua', ...{...daftarArtikel.map((a) => a.kategori)}];
    final q = _kataKunci.toLowerCase();

    // filter kategori DAN pencarian (judul / penulis / ringkasan)
    final hasil = daftarArtikel.where((a) {
      final cocokKategori = _kategori == 'Semua' || a.kategori == _kategori;
      final cocokCari = q.isEmpty ||
          a.judul.toLowerCase().contains(q) ||
          a.penulis.toLowerCase().contains(q) ||
          a.abstrak.toLowerCase().contains(q);
      return cocokKategori && cocokCari;
    }).toList();

    return PageScaffold(
      title: 'Artikel Cuaca',
      subtitle: '${hasil.length} dari ${daftarArtikel.length} artikel',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: TextField(
              controller: _cari,
              onChanged: (v) => setState(() => _kataKunci = v),
              decoration: InputDecoration(
                hintText: 'Cari judul, penulis, atau isi...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _kataKunci.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _cari.clear();
                          setState(() => _kataKunci = '');
                        },
                      ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.zero,
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.border)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide:
                        const BorderSide(color: AppColors.primary, width: 1.6)),
              ),
            ),
          ),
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
            child: hasil.isEmpty
                ? const EmptyState(
                    Icons.search_off_rounded, 'Artikel tidak ditemukan')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    itemCount: hasil.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final a = hasil[i];
                      return AppCard(
                        onTap: () =>
                            goTo(context, ArtikelDetailPage(artikel: a)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Pill(a.kategori, AppColors.primary),
                                const Spacer(),
                                Text('${a.tahun}',
                                    style: const TextStyle(
                                        color: AppColors.textSoft,
                                        fontSize: 12)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(a.judul,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    height: 1.3)),
                            const SizedBox(height: 6),
                            Text(a.penulis,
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
