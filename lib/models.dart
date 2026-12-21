import 'package:flutter/material.dart';

// ======================================================================
// Isi panduan
// ======================================================================

enum JenisBlok { paragraf, subjudul, poin, langkah, tips, awas }

/// Satu potong isi artikel: paragraf, subjudul, daftar poin/langkah, atau kotak tips/peringatan.
class Blok {
  final JenisBlok jenis;
  final List<String> isi;
  const Blok(this.jenis, this.isi);
}

Blok p(String teks) => Blok(JenisBlok.paragraf, [teks]);
Blok sub(String teks) => Blok(JenisBlok.subjudul, [teks]);
Blok poin(List<String> isi) => Blok(JenisBlok.poin, isi);
Blok langkah(List<String> isi) => Blok(JenisBlok.langkah, isi);
Blok tips(String teks) => Blok(JenisBlok.tips, [teks]);
Blok awas(String teks) => Blok(JenisBlok.awas, [teks]);

class Panduan {
  final String id;
  final String judul;
  final String ringkas;
  final IconData ikon;
  final Color warna;
  final int menitBaca;
  final List<Blok> isi;
  const Panduan({
    required this.id,
    required this.judul,
    required this.ringkas,
    required this.ikon,
    required this.warna,
    required this.menitBaca,
    required this.isi,
  });
}

class KelompokPanduan {
  final String judul;
  final List<Panduan> daftar;
  const KelompokPanduan(this.judul, this.daftar);
}

// ======================================================================
// Profil tanaman
// ======================================================================

enum CaraMulai { semai, langsung, stek, umbi }

extension CaraMulaiTeks on CaraMulai {
  String get teks => switch (this) {
        CaraMulai.semai => 'Disemai dulu, lalu dipindah',
        CaraMulai.langsung => 'Benih ditanam langsung',
        CaraMulai.stek => 'Dari stek / anakan',
        CaraMulai.umbi => 'Dari umbi / rimpang',
      };
}

class Tanaman {
  final String id;
  final String nama;
  final String latin;
  final String emoji;
  final String kategori;

  /// 1 = mudah, 2 = sedang, 3 = perlu ketelatenan.
  final int kesulitan;
  final String cahaya;
  final String air;
  final String wadah;
  final String media;
  final CaraMulai cara;

  /// Lama di persemaian sebelum pindah tanam (0 bila tidak disemai).
  final int hariSemai;

  /// Perkiraan hari dari benih/stek ditanam sampai panen pertama.
  final int hariPanen;

  /// true bila bisa dipanen berkali-kali (petik buah / potong daun).
  final bool berulang;

  /// Perkiraan berapa hari masa panen berlangsung (untuk tanaman berulang).
  final int lamaPanen;

  /// Hari mulai pupuk susulan dan selang waktunya (dihitung dari mulai tanam).
  final int pupukMulai;
  final int pupukTiap;

  final String ringkas;
  final List<String> langkah;
  final List<String> pupuk;
  final List<String> hama;
  final String siapPanen;
  final List<String> tips;

  const Tanaman({
    required this.id,
    required this.nama,
    required this.latin,
    required this.emoji,
    required this.kategori,
    required this.kesulitan,
    required this.cahaya,
    required this.air,
    required this.wadah,
    required this.media,
    required this.cara,
    required this.hariSemai,
    required this.hariPanen,
    required this.berulang,
    this.lamaPanen = 0,
    required this.pupukMulai,
    required this.pupukTiap,
    required this.ringkas,
    required this.langkah,
    required this.pupuk,
    required this.hama,
    required this.siapPanen,
    required this.tips,
  });

  String get teksKesulitan => switch (kesulitan) {
        1 => 'Mudah',
        2 => 'Sedang',
        _ => 'Perlu telaten',
      };

  Color get warnaKesulitan => switch (kesulitan) {
        1 => const Color(0xFF2E7D32),
        2 => const Color(0xFFEF6C00),
        _ => const Color(0xFFC62828),
      };

  String get teksPanen {
    if (hariPanen >= 90) {
      final b1 = (hariPanen / 30).round();
      return '± $b1 bulan';
    }
    return '± $hariPanen hari';
  }
}

// ======================================================================
// Catatan kebun pengguna
// ======================================================================

enum JenisCatatan { siram, pupuk, pindah, hama, panen, lain }

extension JenisCatatanInfo on JenisCatatan {
  String get teks => switch (this) {
        JenisCatatan.siram => 'Menyiram',
        JenisCatatan.pupuk => 'Memupuk',
        JenisCatatan.pindah => 'Pindah tanam',
        JenisCatatan.hama => 'Hama / penyakit',
        JenisCatatan.panen => 'Panen',
        JenisCatatan.lain => 'Catatan lain',
      };

  IconData get ikon => switch (this) {
        JenisCatatan.siram => Icons.water_drop_outlined,
        JenisCatatan.pupuk => Icons.science_outlined,
        JenisCatatan.pindah => Icons.move_down,
        JenisCatatan.hama => Icons.bug_report_outlined,
        JenisCatatan.panen => Icons.shopping_basket_outlined,
        JenisCatatan.lain => Icons.edit_note,
      };

  Color get warna => switch (this) {
        JenisCatatan.siram => const Color(0xFF1E88E5),
        JenisCatatan.pupuk => const Color(0xFF8D6E63),
        JenisCatatan.pindah => const Color(0xFF7B1FA2),
        JenisCatatan.hama => const Color(0xFFC62828),
        JenisCatatan.panen => const Color(0xFF2E7D32),
        JenisCatatan.lain => const Color(0xFF546E7A),
      };
}

class Catatan {
  final String id;
  final DateTime tgl;
  final JenisCatatan jenis;
  final String teks;

  /// Untuk panen: berat dalam gram (boleh kosong).
  final double? gram;

  Catatan({required this.id, required this.tgl, required this.jenis, this.teks = '', this.gram});

  Map<String, dynamic> keJson() => {
        'id': id,
        'tgl': tgl.toIso8601String(),
        'jenis': jenis.name,
        'teks': teks,
        if (gram != null) 'gram': gram,
      };

  factory Catatan.dariJson(Map<String, dynamic> j) => Catatan(
        id: j['id'] as String,
        tgl: DateTime.parse(j['tgl'] as String),
        jenis: JenisCatatan.values.firstWhere((e) => e.name == j['jenis'], orElse: () => JenisCatatan.lain),
        teks: (j['teks'] ?? '') as String,
        gram: (j['gram'] as num?)?.toDouble(),
      );
}

/// Satu tanaman (atau satu kelompok tanaman sejenis) yang sedang dirawat pengguna.
class TanamanKu {
  final String id;
  String tanamanId;
  String label;
  DateTime mulai;

  /// true bila dimulai dari menyemai benih; false bila mulai dari bibit siap tanam.
  bool dariSemai;
  int jumlah;
  String lokasi;
  bool selesai;
  final List<Catatan> catatan;

  TanamanKu({
    required this.id,
    required this.tanamanId,
    required this.label,
    required this.mulai,
    required this.dariSemai,
    this.jumlah = 1,
    this.lokasi = '',
    this.selesai = false,
    List<Catatan>? catatan,
  }) : catatan = catatan ?? [];

  Map<String, dynamic> keJson() => {
        'id': id,
        'tanamanId': tanamanId,
        'label': label,
        'mulai': mulai.toIso8601String(),
        'dariSemai': dariSemai,
        'jumlah': jumlah,
        'lokasi': lokasi,
        'selesai': selesai,
        'catatan': catatan.map((c) => c.keJson()).toList(),
      };

  factory TanamanKu.dariJson(Map<String, dynamic> j) => TanamanKu(
        id: j['id'] as String,
        tanamanId: j['tanamanId'] as String,
        label: (j['label'] ?? '') as String,
        mulai: DateTime.parse(j['mulai'] as String),
        dariSemai: (j['dariSemai'] ?? true) as bool,
        jumlah: (j['jumlah'] ?? 1) as int,
        lokasi: (j['lokasi'] ?? '') as String,
        selesai: (j['selesai'] ?? false) as bool,
        catatan: ((j['catatan'] ?? []) as List)
            .map((e) => Catatan.dariJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      );
}
