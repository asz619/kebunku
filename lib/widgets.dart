import 'package:flutter/material.dart';

import 'data/panduan.dart';
import 'layar/tentang.dart';
import 'models.dart';

/// Kotak kecil berisi disclaimer singkat, dengan tautan ke penjelasan lengkap.
class KotakDisclaimer extends StatelessWidget {
  final EdgeInsetsGeometry margin;
  const KotakDisclaimer({super.key, this.margin = const EdgeInsets.fromLTRB(16, 12, 16, 4)});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFE082)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LayarDisclaimer())),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline, size: 20, color: Color(0xFFF57F17)),
              const SizedBox(width: 10),
              Expanded(
                child: Text.rich(
                  TextSpan(children: [
                    const TextSpan(text: disclaimerSingkat),
                    TextSpan(
                      text: '  Selengkapnya',
                      style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600),
                    ),
                  ]),
                  style: const TextStyle(fontSize: 13, height: 1.4, color: Color(0xFF5D4037)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Menampilkan isi artikel (paragraf, daftar, tips, peringatan).
class IsiBlok extends StatelessWidget {
  final List<Blok> isi;
  const IsiBlok(this.isi, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (final b in isi) _blok(context, b)],
    );
  }

  Widget _blok(BuildContext context, Blok b) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    const isiStyle = TextStyle(fontSize: 15.5, height: 1.55);
    switch (b.jenis) {
      case JenisBlok.paragraf:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(b.isi.first, style: isiStyle),
        );
      case JenisBlok.subjudul:
        return Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 8),
          child: Text(b.isi.first, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: cs.primary)),
        );
      case JenisBlok.poin:
      case JenisBlok.langkah:
        final bernomor = b.jenis == JenisBlok.langkah;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              for (var i = 0; i < b.isi.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (bernomor)
                        Container(
                          width: 24,
                          height: 24,
                          margin: const EdgeInsets.only(right: 10, top: 1),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: cs.primaryContainer, shape: BoxShape.circle),
                          child: Text('${i + 1}',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: cs.onPrimaryContainer)),
                        )
                      else
                        Padding(
                          padding: const EdgeInsets.only(left: 6, right: 12, top: 8),
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(color: cs.primary, shape: BoxShape.circle),
                          ),
                        ),
                      Expanded(child: Text(b.isi[i], style: isiStyle)),
                    ],
                  ),
                ),
            ],
          ),
        );
      case JenisBlok.tips:
        return _kotak(Icons.tips_and_updates_outlined, 'Tips', b.isi.first, const Color(0xFFE8F5E9),
            const Color(0xFF2E7D32));
      case JenisBlok.awas:
        return _kotak(Icons.warning_amber_rounded, 'Perhatian', b.isi.first, const Color(0xFFFFEBEE),
            const Color(0xFFC62828));
    }
  }

  Widget _kotak(IconData ikon, String judul, String teks, Color latar, Color warna) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14, top: 2),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: warna, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, color: warna, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: TextStyle(fontWeight: FontWeight.bold, color: warna)),
                const SizedBox(height: 2),
                Text(teks, style: const TextStyle(fontSize: 15, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Lingkaran berisi emoji tanaman.
class AvatarTanaman extends StatelessWidget {
  final Tanaman t;
  final double ukuran;
  const AvatarTanaman(this.t, {super.key, this.ukuran = 48});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(ukuran * 0.3),
      ),
      child: Text(t.emoji, style: TextStyle(fontSize: ukuran * 0.52)),
    );
  }
}

class LabelKecil extends StatelessWidget {
  final String teks;
  final Color warna;
  final IconData? ikon;
  const LabelKecil(this.teks, {super.key, required this.warna, this.ikon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: warna.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[Icon(ikon, size: 13, color: warna), const SizedBox(width: 4)],
          Text(teks, style: TextStyle(fontSize: 12, color: warna, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class JudulBagian extends StatelessWidget {
  final String teks;
  final Widget? aksi;
  const JudulBagian(this.teks, {super.key, this.aksi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 8, 6),
      child: Row(
        children: [
          Expanded(
            child: Text(teks,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          ),
          if (aksi != null) aksi!,
        ],
      ),
    );
  }
}

/// Baris info "ikon - judul - isi" untuk profil tanaman.
class BarisInfo extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String isi;
  const BarisInfo(this.ikon, this.judul, this.isi, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, size: 22, color: cs.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant)),
                const SizedBox(height: 1),
                Text(isi, style: const TextStyle(fontSize: 15, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
