import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

/// Penyimpanan lokal (di HP pengguna). Tidak ada data yang dikirim ke server.
class Simpan extends ChangeNotifier {
  Simpan._();
  static final Simpan i = Simpan._();

  static const _kunciKebun = 'kebun_v1';
  static const _kunciSetuju = 'setuju_disclaimer_v1';
  static const _kunciTandai = 'panduan_dibaca_v1';

  SharedPreferences? _prefs;
  bool siap = false;
  bool setujuDisclaimer = false;
  final List<TanamanKu> kebun = [];
  final Set<String> panduanDibaca = {};

  Future<void> muat() async {
    _prefs = await SharedPreferences.getInstance();
    setujuDisclaimer = _prefs!.getBool(_kunciSetuju) ?? false;
    panduanDibaca
      ..clear()
      ..addAll(_prefs!.getStringList(_kunciTandai) ?? const []);
    kebun.clear();
    final teks = _prefs!.getString(_kunciKebun);
    if (teks != null && teks.isNotEmpty) {
      try {
        final data = jsonDecode(teks) as List;
        kebun.addAll(data.map((e) => TanamanKu.dariJson(Map<String, dynamic>.from(e as Map))));
      } catch (e) {
        debugPrint('Data kebun rusak, diabaikan: $e');
      }
    }
    siap = true;
    notifyListeners();
  }

  Future<void> _tulis() async {
    await _prefs?.setString(_kunciKebun, jsonEncode(kebun.map((t) => t.keJson()).toList()));
    notifyListeners();
  }

  Future<void> setuju() async {
    setujuDisclaimer = true;
    await _prefs?.setBool(_kunciSetuju, true);
    notifyListeners();
  }

  Future<void> tandaiDibaca(String id) async {
    if (!panduanDibaca.add(id)) return;
    await _prefs?.setStringList(_kunciTandai, panduanDibaca.toList());
    notifyListeners();
  }

  static final _acak = Random();
  static String idBaru() =>
      '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_acak.nextInt(1 << 20).toRadixString(36)}';

  TanamanKu? cari(String id) {
    for (final t in kebun) {
      if (t.id == id) return t;
    }
    return null;
  }

  List<TanamanKu> get aktif => kebun.where((t) => !t.selesai).toList()..sort((a, b) => b.mulai.compareTo(a.mulai));
  List<TanamanKu> get arsip => kebun.where((t) => t.selesai).toList()..sort((a, b) => b.mulai.compareTo(a.mulai));

  Future<void> simpanTanaman(TanamanKu t) async {
    final idx = kebun.indexWhere((x) => x.id == t.id);
    if (idx >= 0) {
      kebun[idx] = t;
    } else {
      kebun.add(t);
    }
    await _tulis();
  }

  Future<void> hapusTanaman(String id) async {
    kebun.removeWhere((t) => t.id == id);
    await _tulis();
  }

  Future<void> aturSelesai(TanamanKu t, bool selesai) async {
    t.selesai = selesai;
    await _tulis();
  }

  Future<void> tambahCatatan(TanamanKu t, Catatan c) async {
    t.catatan.add(c);
    t.catatan.sort((a, b) => a.tgl.compareTo(b.tgl));
    await _tulis();
  }

  Future<void> hapusCatatan(TanamanKu t, String idCatatan) async {
    t.catatan.removeWhere((c) => c.id == idCatatan);
    await _tulis();
  }

  Future<void> hapusSemua() async {
    kebun.clear();
    panduanDibaca.clear();
    await _prefs?.remove(_kunciTandai);
    await _tulis();
  }
}
