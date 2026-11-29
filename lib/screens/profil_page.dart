import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/user_data.dart';
import '../widgets/common.dart';
import 'about_page.dart';
import 'login_page.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  void _logout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        icon: const Icon(Icons.logout_rounded, color: AppColors.danger, size: 32),
        title: const Text('Keluar dari akun?'),
        content: const Text(
            'Anda harus login kembali untuk mengakses portal mahasiswa.',
            textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.of(context).pushAndRemoveUntil(
                  fadeRoute(const LoginPage()), (_) => false);
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
              20, MediaQuery.of(context).padding.top + 24, 20, 28),
          decoration: const BoxDecoration(
            gradient: headerGradient,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                    color: AppColors.accent, shape: BoxShape.circle),
                child: const ProfilePhoto(size: 104),
              ),
              const SizedBox(height: 14),
              const Text(namaLengkap,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text('NIM $nimUser',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8), fontSize: 13)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              AppCard(
                child: const Column(
                  children: [
                    InfoRow(Icons.badge_rounded, 'NIM', nimUser),
                    Divider(height: 1, color: AppColors.border),
                    InfoRow(Icons.school_rounded, 'Program Studi', prodiUser),
                    Divider(height: 1, color: AppColors.border),
                    InfoRow(Icons.groups_rounded, 'Kelas', kelasUser),
                    Divider(height: 1, color: AppColors.border),
                    InfoRow(Icons.email_rounded, 'Email', emailUser),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AppCard(
                onTap: () => goTo(context, const AboutPage()),
                child: const Row(children: [
                  IconBox(Icons.info_rounded, AppColors.primary),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text('Biodata Aplikasi',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14)),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded,
                      size: 16, color: AppColors.textSoft),
                ]),
              ),
              const SizedBox(height: 12),
              AppCard(
                onTap: () => _logout(context),
                child: const Row(children: [
                  IconBox(Icons.logout_rounded, AppColors.danger),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text('Logout',
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppColors.danger)),
                  ),
                ]),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
