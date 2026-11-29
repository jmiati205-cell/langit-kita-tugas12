import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/common.dart';
import 'menu_registry.dart';

class SemuaMenuPage extends StatelessWidget {
  const SemuaMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Semua Menu',
      subtitle: '${menuUtama.length} menu cuaca',
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: menuUtama.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final m = menuUtama[i];
          return AppCard(
            onTap: () => goTo(context, m.halaman()),
            child: Row(
              children: [
                IconBox(m.ikon, m.warna, size: 52),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.label,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 15)),
                      const SizedBox(height: 2),
                      Text(m.deskripsi,
                          style: const TextStyle(
                              color: AppColors.textSoft, fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded,
                    size: 16, color: AppColors.textSoft),
              ],
            ),
          );
        },
      ),
    );
  }
}
