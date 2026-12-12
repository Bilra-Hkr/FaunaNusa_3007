import 'package:flutter/material.dart';

import '../models/fauna.dart';
import '../theme/app_theme.dart';

/// Halaman detail. Objek Fauna diterima lewat constructor dari halaman Jelajah.
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.fauna});

  final Fauna fauna;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  _InfoBaris(
                    icon: Icons.shield_outlined,
                    label: 'Status',
                    nilai: '${fauna.statusLabel} (${fauna.statusKonservasi})',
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
