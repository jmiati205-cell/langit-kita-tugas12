import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

class PengingatPage extends StatefulWidget {
  const PengingatPage({super.key});

  @override
  State<PengingatPage> createState() => _PengingatPageState();
}

class _PengingatPageState extends State<PengingatPage> {
  String _filter = 'Semua';

  void _toggle(Pengingat t) {
    setState(() => t.selesai = !t.selesai);
    pengingatNotifier.value++;
  }

  @override
  Widget build(BuildContext context) {
    final selesai = daftarPengingat.where((t) => t.selesai).length;
    final list = daftarPengingat.where((t) {
      if (_filter == 'Belum') return !t.selesai;
      if (_filter == 'Selesai') return t.selesai;
      return true;
    }).toList();

    return PageScaffold(
      title: 'Pengingat',
      subtitle: '$selesai dari ${daftarPengingat.length} selesai',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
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
                    padding: const EdgeInsets.all(20),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final t = list[i];
                      return AppCard(
                        color: t.selesai
                            ? AppColors.success.withValues(alpha: 0.06)
                            : Colors.white,
                        child: Row(
                          children: [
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
                            const SizedBox(width: 8),
                            t.selesai
                                ? IconButton(
                                    tooltip: 'Batalkan',
                                    onPressed: () => _toggle(t),
                                    icon: const Icon(Icons.check_circle_rounded,
                                        color: AppColors.success, size: 32),
                                  )
                                : FilledButton(
                                    onPressed: () => _toggle(t),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                    ),
                                    child: const Text('Selesai',
                                        style: TextStyle(fontSize: 12)),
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
