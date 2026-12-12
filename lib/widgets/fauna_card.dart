import 'package:flutter/material.dart';

import '../models/fauna.dart';
import '../theme/app_theme.dart';

/// Kartu satu hewan di grid Jelajah.
class FaunaCard extends StatelessWidget {
  const FaunaCard({super.key, required this.fauna, this.onTap});

  final Fauna fauna;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE2DDD2)),
      ),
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
                  const SizedBox(height: 4),
                  Text(
                    fauna.pulau,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                    ),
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
