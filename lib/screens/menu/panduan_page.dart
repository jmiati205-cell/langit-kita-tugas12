import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

class PanduanPage extends StatefulWidget {
  const PanduanPage({super.key});

  @override
  State<PanduanPage> createState() => _PanduanPageState();
}

class _PanduanPageState extends State<PanduanPage> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final hasil = daftarPanduan
        .where((b) =>
            b.judul.toLowerCase().contains(_q.toLowerCase()) ||
            b.penulis.toLowerCase().contains(_q.toLowerCase()))
        .toList();
    return PageScaffold(
      title: 'Panduan Cuaca',
      subtitle: '${daftarPanduan.length} panduan tersedia',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: TextField(
              onChanged: (v) => setState(() => _q = v),
              decoration: InputDecoration(
                hintText: 'Cari panduan atau penulis...',
                prefixIcon: const Icon(Icons.search_rounded),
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
          Expanded(
            child: hasil.isEmpty
                ? const EmptyState(Icons.search_off_rounded, 'Panduan tidak ditemukan')
                : GridView.builder(
                    padding: const EdgeInsets.all(20),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.58,
                    ),
                    itemCount: hasil.length,
                    itemBuilder: (context, i) {
                      final b = hasil[i];
                      return GestureDetector(
                        onTap: () => goTo(context, PanduanDetailPage(panduan: b)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: PanduanCover(panduan: b)),
                            const SizedBox(height: 8),
                            Text(b.judul,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700, fontSize: 13)),
                            Text(b.penulis,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: AppColors.textSoft, fontSize: 11)),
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

/// Cover panduan digambar sendiri (gradien + ikon), tanpa gambar dari internet
class PanduanCover extends StatelessWidget {
  final Panduan panduan;
  const PanduanCover({super.key, required this.panduan});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [panduan.warna1, panduan.warna2],
        ),
        borderRadius: const BorderRadius.horizontal(
            left: Radius.circular(6), right: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
              color: panduan.warna2.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 6)),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(14, 14, 10, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(panduan.ikon, color: AppColors.accent, size: 28),
          const Spacer(),
          Text(panduan.judul,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  height: 1.2)),
          const SizedBox(height: 4),
          Text(panduan.penulis,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7), fontSize: 9)),
        ],
      ),
    );
  }
}

class PanduanDetailPage extends StatelessWidget {
  final Panduan panduan;
  const PanduanDetailPage({super.key, required this.panduan});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Detail Panduan',
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: SizedBox(
                width: 170, height: 230, child: PanduanCover(panduan: panduan)),
          ),
          const SizedBox(height: 24),
          Text(panduan.judul,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(panduan.penulis,
              style: const TextStyle(color: AppColors.textSoft)),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              children: [
                InfoRow(Icons.business_rounded, 'Penerbit', panduan.penerbit),
                InfoRow(Icons.calendar_today_rounded, 'Tahun', '${panduan.tahun}'),
                InfoRow(Icons.menu_book_rounded, 'Halaman', '${panduan.halaman}'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionTitle('Sinopsis'),
          Text(panduan.sinopsis, style: const TextStyle(height: 1.6, fontSize: 13)),
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('"${panduan.judul}" disimpan ke daftar bacaan')),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.bookmark_add_rounded),
              label: const Text('Simpan ke Daftar Bacaan'),
            ),
          ),
        ],
      ),
    );
  }
}
