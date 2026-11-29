import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../widgets/common.dart';
import 'chat_page.dart';

class PesanPage extends StatelessWidget {
  const PesanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Pesan',
      subtitle: '${daftarKontak.length} percakapan',
      showBack: false,
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: daftarKontak.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final k = daftarKontak[i];
          return AppCard(
            padding: const EdgeInsets.all(12),
            onTap: () => goTo(context, ChatPage(kontak: k)),
            child: Row(
              children: [
                Avatar(k.nama, k.warna, size: 52),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(k.nama,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 2),
                      Text(k.pesanTerakhir,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 12,
                              color: k.belumDibaca > 0
                                  ? AppColors.text
                                  : AppColors.textSoft)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(k.waktu,
                        style: const TextStyle(
                            color: AppColors.textSoft, fontSize: 11)),
                    const SizedBox(height: 6),
                    if (k.belumDibaca > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                            color: AppColors.accent,
                            borderRadius: BorderRadius.circular(99)),
                        child: Text('${k.belumDibaca}',
                            style: const TextStyle(
                                color: AppColors.secondary,
                                fontSize: 11,
                                fontWeight: FontWeight.w800)),
                      )
                    else
                      const SizedBox(height: 18),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
