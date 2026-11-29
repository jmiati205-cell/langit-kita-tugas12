import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';
import '../../widgets/prakiraan_card.dart';

class PrakiraanPage extends StatelessWidget {
  const PrakiraanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hariIni = DateTime.now().weekday - 1; // 0 = Senin
    return DefaultTabController(
      length: hariList.length,
      initialIndex: hariIni < 6 ? hariIni : 0,
      child: PageScaffold(
        title: 'Prakiraan Cuaca',
        subtitle: 'Senin – Sabtu',
        body: Column(
          children: [
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textSoft,
              indicatorColor: AppColors.accent,
              indicatorWeight: 3,
              dividerColor: AppColors.border,
              labelStyle:
                  const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              tabs: hariList.map((h) => Tab(text: h)).toList(),
            ),
            Expanded(
              child: TabBarView(
                children: hariList.map((h) {
                  final items = prakiraan.where((j) => j.hari == h).toList();
                  if (items.isEmpty) {
                    return const EmptyState(
                        Icons.weekend_rounded, 'Belum ada data prakiraan');
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => PrakiraanCard(items[i]),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
