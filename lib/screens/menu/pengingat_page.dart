import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

/// Menu Pengingat (padanan "Tugas"):
/// checkbox + setState untuk menandai selesai / belum.
class PengingatPage extends StatefulWidget {
  const PengingatPage({super.key});

  @override
  State<PengingatPage> createState() => _PengingatPageState();
}

class _PengingatPageState extends State<PengingatPage> {
  String _filter = 'Semua';

  /// Dipanggil saat checkbox diketuk. setState membangun ulang halaman,
  /// pengingatNotifier memberi tahu Beranda agar ikut diperbarui.
  void _ubahStatus(Pengingat t, bool? nilai) {
    setState(() => t.selesai = nilai ?? !t.selesai);
    pengingatNotifier.value++;
  }

  @override
  Widget build(BuildContext context) {
    final total = daftarPengingat.length;
    final selesai = daftarPengingat.where((t) => t.selesai).length;
    final persen = total == 0 ? 0.0 : selesai / total;
    final list = daftarPengingat.where((t) {
      if (_filter == 'Belum') return !t.selesai;
      if (_filter == 'Selesai') return t.selesai;
      return true;
    }).toList();

    return PageScaffold(
      title: 'Pengingat',
      subtitle: '$selesai dari $total selesai',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('Progres pengingat',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 13)),
                      const Spacer(),
                      Text('${(persen * 100).round()}%',
                          style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: persen,
                      minHeight: 8,
                      backgroundColor: AppColors.border,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Row(
              children: ['Semua', 'Belum', 'Selesai'].map((f) {
                final aktif = f == _filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(f),
                    selected: aktif,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _filter = f),
                    selectedColor: AppColors.primary,
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: AppColors.border),
                    labelStyle: TextStyle(
                        color: aktif ? Colors.white : AppColors.text,
                        fontSize: 12,
                        fontWeight: FontWeight.w600),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const EmptyState(Icons.task_alt_rounded, 'Tidak ada pengingat')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final t = list[i];
                      return AppCard(
                        color: t.selesai
                            ? AppColors.primary.withValues(alpha: 0.06)
                            : Colors.white,
                        padding: const EdgeInsets.fromLTRB(8, 12, 16, 12),
                        onTap: () => _ubahStatus(t, !t.selesai),
                        child: Row(
                          children: [
                            Checkbox(
                              value: t.selesai,
                              onChanged: (v) => _ubahStatus(t, v),
                              activeColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6)),
                              side: const BorderSide(
                                  color: AppColors.primary, width: 1.6),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(t.kategori,
                                      style: const TextStyle(
                                          color: AppColors.primary,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700)),
                                  const SizedBox(height: 2),
                                  Text(t.judul,
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14,
                                          decoration: t.selesai
                                              ? TextDecoration.lineThrough
                                              : null,
                                          color: t.selesai
                                              ? AppColors.textSoft
                                              : AppColors.text)),
                                  const SizedBox(height: 6),
                                  Row(children: [
                                    Icon(Icons.schedule_rounded,
                                        size: 14,
                                        color: t.selesai
                                            ? AppColors.textSoft
                                            : AppColors.danger),
                                    const SizedBox(width: 4),
                                    Text(t.waktu,
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: t.selesai
                                                ? AppColors.textSoft
                                                : AppColors.danger)),
                                  ]),
                                ],
                              ),
                            ),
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
