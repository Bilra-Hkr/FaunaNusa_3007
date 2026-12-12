import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/fauna.dart';
import '../providers/favorit_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

/// Halaman detail. Objek Fauna diterima lewat constructor dari halaman Jelajah.
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.fauna});

  final Fauna fauna;

  /// Bottom sheet untuk menulis catatan sebelum disimpan ke favorit.
  Future<void> _bukaSheetCatatan(BuildContext context) async {
    final controller = TextEditingController();
    final simpan = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          20 + MediaQuery.of(sheetContext).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Simpan ${fauna.nama}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
                hintText: 'Misal: pernah lihat di kebun binatang',
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(sheetContext, true),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );

    if (simpan == true && context.mounted) {
      await context.read<FavoritProvider>().tambah(fauna, controller.text);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${fauna.nama} disimpan ke favorit')),
        );
      }
    }
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // watch: tombol berubah sendiri saat status favorit berubah.
    final sudahFavorit = context.watch<FavoritProvider>().isFavorit(fauna.id);

    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: sudahFavorit
              ? OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  icon: const Icon(Icons.favorite),
                  label: const Text('Hapus dari Favorit'),
                  onPressed: () =>
                      context.read<FavoritProvider>().hapus(fauna.id),
                )
              : FilledButton.icon(
                  icon: const Icon(Icons.favorite_border),
                  label: const Text('Simpan ke Favorit'),
                  onPressed: () => _bukaSheetCatatan(context),
                ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              // Tag Hero harus sama dengan tag di FaunaCard.
              background: Hero(
                tag: 'fauna-${fauna.id}',
                child: Image.network(
                  fauna.gambar,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFFE3EDE5),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.image_not_supported_outlined,
                      size: 48,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fauna.nama,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    fauna.namaLatin,
                    style: const TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _InfoBaris(
                    icon: Icons.place_outlined,
                    label: 'Pulau',
                    nilai: fauna.pulau,
                  ),
                  _InfoBaris(
                    icon: Icons.forest_outlined,
                    label: 'Habitat',
                    nilai: fauna.habitat,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.shield_outlined,
                          size: 20,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 10),
                        const SizedBox(
                          width: 70,
                          child: Text(
                            'Status',
                            style: TextStyle(color: AppColors.textMuted),
                          ),
                        ),
                        StatusBadge(
                          kode: fauna.statusKonservasi,
                          label: fauna.statusLabel,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Tentang',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    fauna.deskripsi,
                    style: const TextStyle(fontSize: 15, height: 1.6),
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

class _InfoBaris extends StatelessWidget {
  const _InfoBaris({
    required this.icon,
    required this.label,
    required this.nilai,
  });

  final IconData icon;
  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 10),
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.textMuted),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
