import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kebunku/data/kendala.dart';
import 'package:kebunku/data/panduan.dart';
import 'package:kebunku/data/tanaman.dart';
import 'package:kebunku/format.dart';
import 'package:kebunku/jadwal.dart';
import 'package:kebunku/layar/panduan.dart';
import 'package:kebunku/layar/tanaman.dart';
import 'package:kebunku/main.dart';
import 'package:kebunku/models.dart';
import 'package:kebunku/simpan.dart';

/// Gulir sampai terlihat, lalu ketuk.
Future<void> ketuk(WidgetTester t, Finder f) async {
  await t.ensureVisible(f.first);
  await t.pumpAndSettle();
  await t.tap(f.hitTestable().first);
  await t.pumpAndSettle();
}

Finder navigasi(String label) => find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

void main() {
  group('jadwal', () {
    test('kangkung ditanam langsung: panen 25 hari lagi', () {
      final h = hariIni();
      final s = Status(TanamanKu(id: 'a', tanamanId: 'kangkung', label: 'K', mulai: h, dariSemai: true));
      expect(s.umur, 0);
      expect(s.adaPindahTanam, isFalse);
      expect(selisihHari(h, s.tglPanen), 25);
      expect(s.fase, 'Tumbuh daun & batang');
    });

    test('cabai dari bibit: masa semai dianggap sudah lewat', () {
      final h = hariIni();
      final s = Status(TanamanKu(id: 'b', tanamanId: 'cabai_rawit', label: 'C', mulai: h, dariSemai: false));
      expect(s.umur, 30);
      expect(s.tglPindah, isNull);
      expect(selisihHari(h, s.tglPanen), 70);
    });

    test('pupuk berikutnya dihitung dari catatan pupuk terakhir', () {
      final h = hariIni();
      final t = TanamanKu(id: 'c', tanamanId: 'kangkung', label: 'K', mulai: tambahHari(h, -10), dariSemai: true);
      expect(Status(t).perluPupuk, isTrue);
      t.catatan.add(Catatan(id: 'x', tgl: tambahHari(h, -1), jenis: JenisCatatan.pupuk));
      expect(Status(t).perluPupuk, isFalse);
      expect(selisihHari(h, Status(t).tglPupukBerikut), 6);
    });

    test('semua profil tanaman masuk akal', () {
      final id = <String>{};
      for (final t in daftarTanaman) {
        expect(id.add(t.id), isTrue, reason: 'id ganda: ${t.id}');
        expect(t.hariPanen, greaterThan(t.hariSemai), reason: t.id);
        expect(t.pupukTiap, greaterThan(0), reason: t.id);
        if (t.cara == CaraMulai.semai) {
          expect(t.hariSemai, greaterThan(0), reason: t.id);
          expect(t.pupukMulai, greaterThan(t.hariSemai), reason: t.id);
        } else {
          expect(t.hariSemai, 0, reason: t.id);
        }
        expect(t.langkah, isNotEmpty, reason: t.id);
        // Setiap tanaman bisa dibuatkan agenda tanpa error.
        expect(Status(TanamanKu(id: 'z', tanamanId: t.id, label: '', mulai: hariIni(), dariSemai: true)).agenda,
            isNotEmpty);
      }
    });

    test('semua kendala lengkap dan menunjuk tanaman yang ada', () {
      final idTanaman = {for (final t in daftarTanaman) t.id};
      final id = <String>{};
      for (final k in daftarKendala) {
        expect(id.add(k.id), isTrue, reason: 'id ganda: ${k.id}');
        expect(k.bagian, isNotEmpty, reason: k.id);
        expect(k.gejala, isNotEmpty, reason: k.id);
        expect(k.penanganan, isNotEmpty, reason: k.id);
        expect(k.pencegahan, isNotEmpty, reason: k.id);
        for (final t in k.tanaman) {
          expect(idTanaman.contains(t), isTrue, reason: '${k.id} -> $t');
        }
      }
      // Setiap bagian tanaman punya minimal satu kendala.
      for (final b in BagianTanaman.values) {
        expect(daftarKendala.any((k) => k.bagian.contains(b)), isTrue, reason: b.name);
      }
    });

    test('semua panduan punya isi dan id unik', () {
      final id = <String>{};
      for (final p in semuaPanduan) {
        expect(id.add(p.id), isTrue, reason: p.id);
        expect(p.isi, isNotEmpty, reason: p.id);
      }
    });
  });

  test('format angka Indonesia', () {
    expect(angka(1234.5), '1.234,5');
    expect(angka(12), '12');
    expect(berat(1500), '1,5 kg');
    expect(bacaAngka('1,5'), 1.5);
  });

  testWidgets('alur utama: disclaimer, panduan, tambah tanaman, catat', (t) async {
    t.view.physicalSize = const Size(1080, 2400);
    t.view.devicePixelRatio = 2.625;
    addTearDown(t.view.reset);

    SharedPreferences.setMockInitialValues({});
    await Simpan.i.muat();
    await t.pumpWidget(const KebunKuApp());
    await t.pumpAndSettle();

    // Disclaimer muncul saat pertama dibuka.
    expect(find.text('Saya mengerti'), findsOneWidget);
    await t.tap(find.text('Saya mengerti'));
    await t.pumpAndSettle();
    expect(Simpan.i.setujuDisclaimer, isTrue);
    expect(find.text('Yuk mulai berkebun di rumah!'), findsOneWidget);

    // Buka satu panduan.
    await t.tap(navigasi('Panduan'));
    await t.pumpAndSettle();
    await ketuk(t, find.descendant(of: find.byType(DaftarPanduan), matching: find.text(pMulai.judul)));
    expect(find.text('Perlengkapan dasar'), findsOneWidget);
    expect(find.textContaining('salah satu metode'), findsWidgets);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();

    // Lihat profil tanaman.
    await t.tap(navigasi('Tanaman'));
    await t.pumpAndSettle();
    await ketuk(t, find.descendant(of: find.byType(DaftarTanaman), matching: find.text('Cabai Rawit')));
    expect(find.text('Capsicum frutescens'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();

    // Tambah tanaman di Kebunku.
    await t.tap(navigasi('Kebunku'));
    await t.pumpAndSettle();
    await t.tap(find.text('Tambah tanaman'));
    await t.pumpAndSettle();
    await t.tap(find.text('Pilih tanaman'));
    await t.pumpAndSettle();
    await ketuk(
        t,
        find.descendant(
            of: find.byWidgetPredicate((w) => w is DaftarTanaman && w.pilih), matching: find.text('Kangkung Darat')));
    expect(find.text('Perkiraan jadwal'), findsOneWidget);
    await ketuk(t, find.text('Simpan'));

    expect(Simpan.i.aktif.length, 1);
    expect(find.text('Perkiraan panen'), findsOneWidget);

    // Tambah catatan siram.
    await t.tap(find.text('Catat'));
    await t.pumpAndSettle();
    await ketuk(t, find.text('Simpan catatan'));
    expect(Simpan.i.aktif.first.catatan.length, 1);
    expect(Simpan.i.aktif.first.catatan.first.jenis, JenisCatatan.siram);

    // Data tetap ada setelah dimuat ulang.
    await Simpan.i.muat();
    expect(Simpan.i.aktif.length, 1);

    // Alat hitung bisa dibuka.
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    await t.tap(navigasi('Alat'));
    await t.pumpAndSettle();
    expect(find.text('Total media'), findsOneWidget);

    // Cek kendala dari Beranda: saring bagian buah, buka antraknosa.
    await t.tap(navigasi('Beranda'));
    await t.pumpAndSettle();
    await ketuk(t, find.text('Tanaman bermasalah?'));
    expect(find.text('Cek Kendala Tanaman'), findsOneWidget);
    await ketuk(t, find.widgetWithText(ChoiceChip, 'Bunga & buah'));
    await ketuk(t, find.text('Antraknosa (patek)'));
    expect(find.text('Gejala yang terlihat'), findsOneWidget);
  });
}
