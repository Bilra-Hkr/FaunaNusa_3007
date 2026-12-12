import 'package:flutter/material.dart';

/// Label kecil status konservasi IUCN, warnanya sesuai tingkat ancaman.
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.kode, this.label});

  final String kode; // CR, EN, VU, NT, LC
  final String? label; // misal "Kritis"; kalau null hanya kode

  static const _warna = {
    'CR': (Color(0xFFFBE3E1), Color(0xFF9B1C14)),
    'EN': (Color(0xFFFCE8D6), Color(0xFF9A4508)),
    'VU': (Color(0xFFFBF0C9), Color(0xFF765A00)),
    'NT': (Color(0xFFE6EEF7), Color(0xFF2D5680)),
    'LC': (Color(0xFFE3EDE5), Color(0xFF1E4D3B)),
  };

  @override
  Widget build(BuildContext context) {
    final (latar, teks) =
        _warna[kode] ?? (const Color(0xFFEDEDED), const Color(0xFF444444));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label == null ? kode : '$kode $label',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: teks,
        ),
      ),
    );
  }
}
