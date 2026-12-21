// Screenshot Play Store otomatis TANPA emulator (workflow "Screenshot Play Store").
//
// Aplikasi dirender langsung oleh mesin Flutter di server Linux GitHub
// (layar 1080x1920, 9:16) dengan font Roboto dan emoji Noto. Hasil di-commit ke
// web/play/screenshot/. Test ini hanya jalan bila FONT_DIRS diisi (di workflow).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kebunku/format.dart';
import 'package:kebunku/layar/panduan.dart';
import 'package:kebunku/main.dart';
import 'package:kebunku/models.dart';
import 'package:kebunku/simpan.dart';

final laporan = <String>[];
var nomor = 0;

Future<void> jeda(WidgetTester t, [int ms = 600]) async {
  for (var i = 0; i < ms ~/ 100 + 1; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> foto(WidgetTester t, String nama) async {
  await jeda(t, 1000);
  nomor++;
  final file = 'shots/${nomor.toString().padLeft(2, '0')}-$nama.png';
  await expectLater(find.byType(MaterialApp), matchesGoldenFile(file));
  laporan.add('OK  $nama');
}

Future<void> ketuk(WidgetTester t, Finder f) async {
  for (var i = 0; f.evaluate().isEmpty; i++) {
    if (i > 30) throw TestFailure('Tidak ketemu: $f');
    await jeda(t, 200);
  }
  if (f.hitTestable().evaluate().isEmpty) {
    await t.ensureVisible(f.first);
    await jeda(t);
  }
  await t.tap(f.hitTestable().first);
  await jeda(t);
}

Future<void> kembali(WidgetTester t) async {
  await t.binding.handlePopRoute();
  await jeda(t);
}

Future<void> langkah(String nama, Future<void> Function() f) async {
  try {
    await f();
  } catch (e) {
    laporan.add('GAGAL  $nama: $e');
  }
}

Finder navigasi(String label) => find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

/// Roboto, ikon Material, dan emoji (tanpa ini teks tampil sebagai kotak).
Future<void> muatFont() async {
  final roboto = FontLoader('Roboto');
  final ikon = FontLoader('MaterialIcons');
  final emoji = FontLoader('NotoColorEmoji');
  var nR = 0, nI = 0, nE = 0;
  final dirs = (Platform.environment['FONT_DIRS'] ?? '').split(':').where((d) => d.isNotEmpty);
  for (final d in dirs) {
    final dir = Directory(d);
    if (!dir.existsSync()) continue;
    for (final f in dir.listSync(recursive: true).whereType<File>()) {
      final nama = f.uri.pathSegments.last;
      final data = Future.value(ByteData.view(f.readAsBytesSync().buffer));
      if (RegExp(r'^Roboto-[A-Za-z]+\.ttf$').hasMatch(nama)) {
        roboto.addFont(data);
        nR++;
      } else if (nama == 'MaterialIcons-Regular.otf') {
        ikon.addFont(data);
        nI++;
      } else if (nama == 'NotoColorEmoji.ttf') {
        emoji.addFont(data);
        nE++;
      }
    }
  }
  await roboto.load();
  await ikon.load();
  await emoji.load();
  laporan.add('font Roboto: $nR, ikon: $nI, emoji: $nE');
}

Future<void> isiData() async {
  final h = hariIni();
  DateTime m(int n) => tambahHari(h, -n);
  var id = 0;
  String i() => 'c${id++}';

  await Simpan.i.simpanTanaman(TanamanKu(
    id: 'cabai',
    tanamanId: 'cabai_rawit',
    label: 'Cabai rawit teras',
    mulai: m(62),
    dariSemai: true,
    jumlah: 6,
    lokasi: 'Teras depan',
    catatan: [
      Catatan(id: i(), tgl: m(62), jenis: JenisCatatan.lain, teks: 'Semai 12 benih di tray'),
      Catatan(id: i(), tgl: m(32), jenis: JenisCatatan.pindah, teks: '6 bibit terbaik ke polybag 35×35'),
      Catatan(id: i(), tgl: m(22), jenis: JenisCatatan.pupuk, teks: 'NPK dikocor 250 ml per tanaman'),
      Catatan(id: i(), tgl: m(15), jenis: JenisCatatan.hama, teks: 'Kutu daun di pucuk, disemprot air sabun'),
      Catatan(id: i(), tgl: m(11), jenis: JenisCatatan.pupuk, teks: 'NPK dikocor 250 ml per tanaman'),
      Catatan(id: i(), tgl: m(1), jenis: JenisCatatan.siram),
    ],
  ));
  await Simpan.i.simpanTanaman(TanamanKu(
    id: 'pakcoy',
    tanamanId: 'pakcoy',
    label: 'Pakcoy rak atas',
    mulai: m(38),
    dariSemai: true,
    jumlah: 8,
    lokasi: 'Rak samping',
    catatan: [
      Catatan(id: i(), tgl: m(24), jenis: JenisCatatan.pindah),
      Catatan(id: i(), tgl: m(10), jenis: JenisCatatan.pupuk, teks: 'POC'),
      Catatan(id: i(), tgl: m(3), jenis: JenisCatatan.pupuk, teks: 'POC'),
    ],
  ));
  await Simpan.i.simpanTanaman(TanamanKu(
    id: 'kangkung',
    tanamanId: 'kangkung',
    label: 'Kangkung bak',
    mulai: m(9),
    dariSemai: true,
    jumlah: 20,
  ));
  await Simpan.i.simpanTanaman(TanamanKu(
    id: 'tomat',
    tanamanId: 'tomat',
    label: 'Tomat ceri',
    mulai: m(18),
    dariSemai: true,
    jumlah: 4,
    lokasi: 'Atap dak',
  ));
  await Simpan.i.simpanTanaman(TanamanKu(
    id: 'bayam',
    tanamanId: 'bayam',
    label: 'Bayam hijau',
    mulai: m(70),
    dariSemai: true,
    jumlah: 15,
    selesai: true,
    catatan: [Catatan(id: i(), tgl: m(44), jenis: JenisCatatan.panen, gram: 1200)],
  ));
}

void main() {
  final adaFont = (Platform.environment['FONT_DIRS'] ?? '').isNotEmpty;

  testWidgets('screenshot Play Store', skip: !adaFont, (t) async {
    t.view.physicalSize = const Size(1080, 1920);
    t.view.devicePixelRatio = 2.625;
    addTearDown(t.view.reset);

    // Tanpa ini tombol yang baru diketuk tampil dengan bingkai fokus tebal.
    FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTouch;
    await t.runAsync(muatFont);
    SharedPreferences.setMockInitialValues({'setuju_disclaimer_v1': true});
    await t.runAsync(() async {
      await Simpan.i.muat();
      await isiData();
    });

    KebunKuApp.fontCadangan = const ['NotoColorEmoji'];
    await t.pumpWidget(const KebunKuApp());
    await jeda(t);

    await langkah('beranda', () => foto(t, 'beranda'));

    await langkah('panduan', () async {
      await ketuk(t, navigasi('Panduan'));
      await foto(t, 'panduan');
    });

    await langkah('baca pupuk', () async {
      final judul = find.descendant(of: find.byType(DaftarPanduan), matching: find.text('Memilih & Memakai Pupuk'));
      await t.scrollUntilVisible(judul, 300,
          scrollable: find.descendant(of: find.byType(DaftarPanduan), matching: find.byType(Scrollable)).first);
      await jeda(t);
      await ketuk(t, judul);
      await foto(t, 'baca-pupuk');
      await kembali(t);
    });

    await langkah('tanaman', () async {
      await ketuk(t, navigasi('Tanaman'));
      await foto(t, 'tanaman');
    });

    await langkah('profil cabai', () async {
      await ketuk(t, find.text('Cabai Rawit'));
      await foto(t, 'profil-cabai');
      await kembali(t);
    });

    await langkah('kebunku', () async {
      await ketuk(t, navigasi('Kebunku'));
      await foto(t, 'kebunku');
    });

    await langkah('detail cabai', () async {
      await ketuk(t, find.text('Cabai rawit teras'));
      await foto(t, 'detail-cabai');
      await kembali(t);
    });

    await langkah('cek kendala', () async {
      await ketuk(t, navigasi('Beranda'));
      await ketuk(t, find.text('Tanaman bermasalah?'));
      await ketuk(t, find.widgetWithText(ChoiceChip, 'Bunga & buah'));
      await foto(t, 'cek-kendala');
    });

    await langkah('detail kendala', () async {
      await ketuk(t, find.text('Antraknosa (patek)'));
      await foto(t, 'detail-kendala');
      await kembali(t);
      await kembali(t);
    });

    await langkah('alat', () async {
      await ketuk(t, navigasi('Alat'));
      await foto(t, 'alat');
    });

    await t.runAsync(() async {
      await File('test/shots/LAPORAN.txt').create(recursive: true);
      await File('test/shots/LAPORAN.txt').writeAsString(laporan.join('\n'));
    });
    // ignore: avoid_print
    print('===== LAPORAN =====\n${laporan.join('\n')}');
  });
}
