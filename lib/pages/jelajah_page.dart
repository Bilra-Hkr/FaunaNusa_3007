import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/fauna_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/fauna_card.dart';
import '../widgets/pulau_chip.dart';
import 'detail_page.dart';

class JelajahPage extends StatefulWidget {
  const JelajahPage({super.key});

  @override
  State<JelajahPage> createState() => _JelajahPageState();
}

class _JelajahPageState extends State<JelajahPage> {
  final _cariController = TextEditingController();
  // BONUS 1 (debounce): timer yang di-reset setiap kali teks berubah.
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    // Ambil data setelah frame pertama; read() karena ini aksi, bukan tampilan.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FaunaProvider>().loadFauna();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _cariController.dispose();
    super.dispose();
  }

  // BONUS 1 (debounce): filter baru dijalankan 400 ms setelah pengguna berhenti mengetik.
  void _onCariBerubah(String teks) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      context.read<FaunaProvider>().cari(teks);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Row(
          children: [
            AppLogo(size: 36),
            SizedBox(width: 12),
            Text(
              'Jelajah satwa',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    // watch() supaya halaman dibangun ulang setiap provider berubah.
    final provider = context.watch<FaunaProvider>();

    switch (provider.status) {
      case FaunaStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case FaunaStatus.error:
        return _PesanKeadaan(
          icon: Icons.wifi_off_rounded,
          judul: 'Gagal memuat data',
          pesan: provider.errorMessage,
          tombol: 'Coba Lagi',
          onPressed: () => context.read<FaunaProvider>().loadFauna(),
        );

      case FaunaStatus.empty:
        return _PesanKeadaan(
          icon: Icons.search_off_rounded,
          judul: 'Belum ada satwa',
          pesan: 'Data fauna masih kosong.',
          tombol: 'Muat Ulang',
          onPressed: () => context.read<FaunaProvider>().loadFauna(),
        );

      case FaunaStatus.loaded:
        final items = provider.items;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BONUS 2 (cache offline): banner saat data berasal dari SQLite.
            if (provider.offline)
              _BannerOffline(
                pesan: provider.errorMessage,
                onCobaLagi: () => context.read<FaunaProvider>().loadFauna(),
              ),
            // BONUS 1 (debounce): kolom pencarian nama satwa.
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: TextField(
                controller: _cariController,
                onChanged: _onCariBerubah,
                textInputAction: TextInputAction.search,
                decoration: const InputDecoration(
                  hintText: 'Cari nama satwa',
                  prefixIcon: Icon(Icons.search_rounded),
                  isDense: true,
                ),
              ),
            ),
            // Baris chip filter pulau, bisa digeser ke samping.
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: provider.daftarPulau.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final pulau = provider.daftarPulau[index];
                  return PulauChip(
                    label: pulau,
                    terpilih: pulau == provider.pulauTerpilih,
                    onTap: () =>
                        context.read<FaunaProvider>().pilihPulau(pulau),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Text(
                '${items.length} satwa ditemukan · tarik ke bawah untuk muat ulang',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            Expanded(
              // Gesture tarik ke bawah untuk mengambil ulang data dari API.
              child: RefreshIndicator(
                onRefresh: () => context.read<FaunaProvider>().refresh(),
                child: GridView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.78,
                  ),
                  itemBuilder: (context, index) {
                    final fauna = items[index];
                    return FaunaCard(
                      fauna: fauna,
                      // Kirim objek fauna ke DetailPage lewat constructor.
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(fauna: fauna),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
    }
  }
}

/// Tampilan untuk keadaan error dan kosong.
class _PesanKeadaan extends StatelessWidget {
  const _PesanKeadaan({
    required this.icon,
    required this.judul,
    required this.pesan,
    required this.tombol,
    required this.onPressed,
  });

  final IconData icon;
  final String judul;
  final String pesan;
  final String tombol;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 72, color: const Color(0xFF8FA898)),
            const SizedBox(height: 12),
            Text(
              judul,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 180,
              child: FilledButton(onPressed: onPressed, child: Text(tombol)),
            ),
          ],
        ),
      ),
    );
  }
}

/// BONUS 2 (cache offline): pemberitahuan bahwa data diambil dari cache SQLite karena API gagal.
class _BannerOffline extends StatelessWidget {
  const _BannerOffline({required this.pesan, required this.onCobaLagi});

  final String pesan;
  final VoidCallback onCobaLagi;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_off_rounded, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Mode offline: menampilkan data terakhir. $pesan',
              style: const TextStyle(fontSize: 12),
            ),
          ),
          TextButton(onPressed: onCobaLagi, child: const Text('Coba Lagi')),
        ],
      ),
    );
  }
}
