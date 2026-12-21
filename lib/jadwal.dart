import 'package:flutter/material.dart';

import 'data/tanaman.dart';
import 'format.dart';
import 'models.dart';

/// Perhitungan umur, fase, dan agenda untuk tanaman yang sedang dirawat.
/// Semua angka adalah perkiraan dari profil tanaman, bukan kepastian.
class Status {
  final TanamanKu t;
  final Tanaman profil;
  final DateTime hari;
  Status(this.t, {DateTime? pada})
      : profil = tanamanById(t.tanamanId),
        hari = pada ?? hariIni();

  /// Hari sejak tanggal mulai di catatan pengguna.
  int get hariBerjalan => selisihHari(t.mulai, hari);

  /// Bila mulai dari bibit siap tanam, masa semai dianggap sudah lewat.
  int get geser => (!t.dariSemai) ? profil.hariSemai : 0;

  /// Umur tanaman dihitung dari benih (atau stek/umbi) ditanam.
  int get umur => hariBerjalan + geser;

  DateTime tanggalUmur(int u) => tambahHari(t.mulai, u - geser);

  bool get adaPindahTanam => t.dariSemai && profil.hariSemai > 0;
  DateTime? get tglPindah => adaPindahTanam ? tanggalUmur(profil.hariSemai) : null;
  DateTime get tglPanen => tanggalUmur(profil.hariPanen);
  DateTime? get tglPanenAkhir => profil.berulang ? tanggalUmur(profil.hariPanen + profil.lamaPanen) : null;

  int get sisaHariPanen => selisihHari(hari, tglPanen);

  double get kemajuan => (umur / profil.hariPanen).clamp(0.0, 1.0);

  bool get sudahPindah => t.catatan.any((c) => c.jenis == JenisCatatan.pindah);

  Catatan? get pupukTerakhir {
    Catatan? hasil;
    for (final c in t.catatan) {
      if (c.jenis != JenisCatatan.pupuk) continue;
      if (hasil == null || c.tgl.isAfter(hasil.tgl)) hasil = c;
    }
    return hasil;
  }

  Catatan? get siramTerakhir {
    Catatan? hasil;
    for (final c in t.catatan) {
      if (c.jenis != JenisCatatan.siram) continue;
      if (hasil == null || c.tgl.isAfter(hasil.tgl)) hasil = c;
    }
    return hasil;
  }

  double get totalPanenGram =>
      t.catatan.where((c) => c.jenis == JenisCatatan.panen).fold(0.0, (a, c) => a + (c.gram ?? 0));

  /// Tanggal pupuk susulan berikutnya.
  DateTime get tglPupukBerikut {
    final akhir = pupukTerakhir;
    if (akhir != null) return tambahHari(tanpaJam(akhir.tgl), profil.pupukTiap);
    return tanggalUmur(profil.pupukMulai);
  }

  bool get perluPupuk => !t.selesai && selisihHari(tglPupukBerikut, hari) >= 0 && !lewatMasaPanen;

  bool get lewatMasaPanen {
    final akhir = tglPanenAkhir ?? tambahHari(tglPanen, 21);
    return hari.isAfter(akhir);
  }

  String get fase {
    if (t.selesai) return 'Selesai';
    if (hariBerjalan < 0) return 'Belum mulai';
    if (adaPindahTanam && umur < profil.hariSemai) return 'Persemaian';
    if (umur >= profil.hariPanen) {
      return profil.berulang && !lewatMasaPanen ? 'Masa panen' : 'Siap panen';
    }
    final buah = profil.kategori == kategoriBuah;
    if (umur >= profil.hariPanen * 0.6) return buah ? 'Berbunga & berbuah' : 'Menjelang panen';
    return 'Tumbuh daun & batang';
  }

  Color get warnaFase => switch (fase) {
        'Persemaian' => const Color(0xFF7B1FA2),
        'Tumbuh daun & batang' => const Color(0xFF2E7D32),
        'Berbunga & berbuah' => const Color(0xFFEF6C00),
        'Menjelang panen' => const Color(0xFFEF6C00),
        'Masa panen' || 'Siap panen' => const Color(0xFFC62828),
        _ => const Color(0xFF546E7A),
      };

  /// Agenda perkiraan, urut tanggal.
  List<Agenda> get agenda {
    final a = <Agenda>[
      Agenda(t.mulai, t.dariSemai || profil.hariSemai == 0 ? 'Mulai tanam (${profil.cara.teks.toLowerCase()})' : 'Bibit ditanam',
          Icons.flag_outlined),
    ];
    final pindah = tglPindah;
    if (pindah != null) a.add(Agenda(pindah, 'Pindah bibit ke wadah tanam', Icons.move_down));
    var tp = tanggalUmur(profil.pupukMulai);
    var n = 0;
    while (!tp.isAfter(tglPanenAkhir ?? tglPanen) && n < 6) {
      a.add(Agenda(tp, n == 0 ? 'Pupuk susulan pertama' : 'Pupuk susulan ke-${n + 1}', Icons.science_outlined));
      tp = tambahHari(tp, profil.pupukTiap);
      n++;
    }
    a.add(Agenda(tglPanen, profil.berulang ? 'Perkiraan panen pertama' : 'Perkiraan panen', Icons.shopping_basket_outlined));
    final akhir = tglPanenAkhir;
    if (akhir != null) a.add(Agenda(akhir, 'Perkiraan akhir masa panen', Icons.event_available));
    a.sort((x, y) => x.tgl.compareTo(y.tgl));
    return a;
  }

  /// Tugas yang perlu dicek hari ini.
  List<Tugas> get tugas {
    if (t.selesai || hariBerjalan < 0) return const [];
    final hasil = <Tugas>[];
    final pindah = tglPindah;
    if (pindah != null && !sudahPindah && selisihHari(pindah, hari) >= -2) {
      hasil.add(Tugas(t, JenisCatatan.pindah, 'Pindahkan bibit ke wadah tanam',
          'Bibit siap dipindah bila sudah punya 3–5 daun sejati. Lakukan sore hari.'));
    }
    if (perluPupuk && (!adaPindahTanam || sudahPindah || umur >= profil.hariSemai + 7)) {
      final akhir = pupukTerakhir;
      hasil.add(Tugas(t, JenisCatatan.pupuk, 'Waktunya pupuk susulan',
          akhir == null ? 'Belum ada catatan memupuk.' : 'Terakhir dipupuk ${relatif(akhir.tgl)}.'));
    }
    if (umur >= profil.hariPanen - 3 && !lewatMasaPanen) {
      hasil.add(Tugas(t, JenisCatatan.panen, profil.berulang ? 'Cek hasil yang siap dipetik' : 'Cek apakah sudah siap panen',
          profil.siapPanen));
    }
    return hasil;
  }
}

class Agenda {
  final DateTime tgl;
  final String judul;
  final IconData ikon;
  const Agenda(this.tgl, this.judul, this.ikon);
}

class Tugas {
  final TanamanKu t;
  final JenisCatatan jenis;
  final String judul;
  final String ket;
  const Tugas(this.t, this.jenis, this.judul, this.ket);
}
