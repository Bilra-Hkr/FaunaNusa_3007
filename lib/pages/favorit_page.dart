import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorit_provider.dart';
import '../theme/app_theme.dart';

/// Daftar fauna favorit dari SQLite. Geser ke kiri untuk menghapus.
class FavoritPage extends StatelessWidget {
  const FavoritPage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: daftar ikut berubah saat favorit ditambah dari halaman Detail.
    final items = context.watch<FavoritProvider>().items;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorit saya',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: items.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 72,
                      color: Color(0xFF8FA898),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Belum ada favorit',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Buka detail satwa lalu tekan Simpan ke Favorit.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final fav = items[index];
                return Dismissible(
                  key: ValueKey(fav.faunaId),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF9B1C14),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.delete_outline,
                      color: Colors.white,
                    ),
                  ),
                  onDismissed: (_) {
                    final provider = context.read<FavoritProvider>();
                    provider.hapus(fav.faunaId);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${fav.nama} dihapus dari favorit'),
                        action: SnackBarAction(
                          label: 'Batalkan',
                          onPressed: () => provider.simpanUlang(fav),
                        ),
                      ),
                    );
                  },
                  child: Card(
                    color: Colors.white,
                    elevation: 0,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Color(0xFFE2DDD2)),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          fav.gambar,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox(
                                width: 64,
                                height: 64,
                                child: Icon(Icons.image_not_supported_outlined),
                              ),
                        ),
                      ),
                      title: Text(
                        fav.nama,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        fav.catatan.isEmpty
                            ? fav.pulau
                            : '${fav.pulau} · ${fav.catatan}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
