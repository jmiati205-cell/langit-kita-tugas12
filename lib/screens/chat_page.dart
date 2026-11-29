import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../widgets/common.dart';

class ChatPage extends StatefulWidget {
  final Kontak kontak;
  const ChatPage({super.key, required this.kontak});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  late final List<Pesan> _pesan = [
    const Pesan('Selamat pagi, ada yang bisa dibantu?', false, '09.30'),
    const Pesan('Pagi, hari ini perlu bawa payung?', true, '09.35'),
    Pesan(widget.kontak.pesanTerakhir, false, widget.kontak.waktu),
  ];

  String _sekarang() {
    final n = DateTime.now();
    return '${n.hour.toString().padLeft(2, '0')}.${n.minute.toString().padLeft(2, '0')}';
  }

  void _keBawah() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  void _kirim() {
    final t = _input.text.trim();
    if (t.isEmpty) return;
    setState(() => _pesan.add(Pesan(t, true, _sekarang())));
    _input.clear();
    _keBawah();
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => _pesan.add(Pesan('Siap, terima kasih infonya! 🌤️', false, _sekarang())));
      _keBawah();
    });
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: widget.kontak.nama,
      subtitle: 'Online',
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(20),
              itemCount: _pesan.length,
              itemBuilder: (context, i) {
                final p = _pesan[i];
                return Align(
                  alignment:
                      p.saya ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.75),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: p.saya ? AppColors.primary : Colors.white,
                      border: p.saya
                          ? null
                          : Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: Radius.circular(p.saya ? 18 : 4),
                        bottomRight: Radius.circular(p.saya ? 4 : 18),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(p.teks,
                            style: TextStyle(
                                color: p.saya ? Colors.white : AppColors.text,
                                fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(p.waktu,
                            style: TextStyle(
                                color: p.saya
                                    ? Colors.white70
                                    : AppColors.textSoft,
                                fontSize: 10)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      onSubmitted: (_) => _kirim(),
                      decoration: InputDecoration(
                        hintText: 'Tulis pesan...',
                        filled: true,
                        fillColor: AppColors.bg,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(99),
                            borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filled(
                    onPressed: _kirim,
                    style: IconButton.styleFrom(
                        backgroundColor: AppColors.accent),
                    icon: const Icon(Icons.send_rounded,
                        color: AppColors.secondary),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
