import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import 'common.dart';

class PrakiraanCard extends StatelessWidget {
  final PrakiraanItem item;
  const PrakiraanCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 62,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(item.mulai,
                    style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                        fontSize: 15)),
                Text(item.selesai,
                    style: const TextStyle(
                        color: AppColors.textSoft, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.kondisi,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.location_on_rounded,
                      size: 14, color: AppColors.textSoft),
                  const SizedBox(width: 4),
                  Text(item.lokasi,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textSoft)),
                ]),
                const SizedBox(height: 2),
                Row(children: [
                  const Icon(Icons.thermostat_rounded,
                      size: 14, color: AppColors.textSoft),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(item.detail,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSoft)),
                  ),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
