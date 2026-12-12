import 'package:flutter/material.dart';

import '../models/fauna.dart';
import '../theme/app_theme.dart';
import 'status_badge.dart';

/// Kartu satu hewan di grid Jelajah.
class FaunaCard extends StatelessWidget {
  const FaunaCard({super.key, required this.fauna, this.onTap});

  final Fauna fauna;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // Warna dan bentuk kartu diambil dari cardTheme (terang/gelap).
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              // Hero: gambar "terbang" ke halaman detail dengan tag yang sama.
              child: Hero(
                tag: 'fauna-${fauna.id}',
                child: Image.network(
                  fauna.gambar,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Selama gambar diunduh, tampilkan indikator loading.
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  },
                  // Kalau gambar gagal dimuat, tampilkan ikon pengganti.
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFE3EDE5),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: AppColors.primary,
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fauna.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    fauna.namaLatin,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      StatusBadge(kode: fauna.statusKonservasi),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          fauna.pulau,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
