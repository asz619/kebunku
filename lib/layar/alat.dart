import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../format.dart';

class LayarAlat extends StatelessWidget {
  const LayarAlat({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Alat Hitung'),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: 'Media tanam'),
              Tab(text: 'Takaran pupuk'),
              Tab(text: 'Jarak tanam'),
            ],
          ),
        ),
        body: const TabBarView(children: [HitungMedia(), HitungLarutan(), HitungJarak()]),
      ),
    );
  }
}

// ---------------------------------------------------------------- bantu

class _Hasil extends StatelessWidget {
  final List<(String, String)> baris;
  final String? catatan;
  const _Hasil(this.baris, {this.catatan});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: cs.primaryContainer.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (k, v) in baris)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(child: Text(k, style: const TextStyle(fontSize: 15))),
                  Text(v, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          if (catatan != null) ...[
            const SizedBox(height: 6),
            Text(catatan!, style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant, height: 1.4)),
          ],
        ],
      ),
    );
  }
}

Widget _kolomAngka(TextEditingController c, String label, {String? satuan, VoidCallback? ubah}) => TextField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label, suffixText: satuan, border: const OutlineInputBorder()),
      onChanged: (_) => ubah?.call(),
    );

/// Dropdown bergaya kolom isian.
class _Pilihan<T> extends StatelessWidget {
  final String label;
  final T nilai;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  const _Pilihan({required this.label, required this.nilai, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.fromLTRB(12, 4, 8, 4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(value: nilai, isExpanded: true, items: items, onChanged: onChanged),
      ),
    );
  }
}

// ---------------------------------------------------------------- media tanam

class _Wadah {
  final String nama;

  /// Lebar polybag terlipat (cm), atau diameter pot bila [pot] true.
  final double lebar;
  final double tinggi;
  final bool pot;
  const _Wadah(this.nama, this.lebar, this.tinggi, {this.pot = false});

  /// Perkiraan isi (liter). Polybag terlipat lebar L dianggap menjadi tabung berkeliling 2L,
  /// diisi sekitar 85% tingginya.
  double get liter {
    final r = pot ? lebar / 2 : lebar / math.pi;
    final isi = tinggi * (pot ? 0.9 : 0.85);
    return math.pi * r * r * isi / 1000;
  }
}

const _wadahUmum = [
  _Wadah('Polybag 25×25 cm', 25, 25),
  _Wadah('Polybag 30×30 cm', 30, 30),
  _Wadah('Polybag 35×35 cm', 35, 35),
  _Wadah('Polybag 40×40 cm', 40, 40),
  _Wadah('Polybag 50×50 cm', 50, 50),
];

const _campuran = [
  ('Tanah : kompos : sekam = 1 : 1 : 1', [('Tanah', 1.0), ('Kompos / pupuk kandang', 1.0), ('Sekam', 1.0)]),
  ('Tanah : kompos = 2 : 1', [('Tanah', 2.0), ('Kompos / pupuk kandang', 1.0)]),
  ('Tanah : kompos = 1 : 1', [('Tanah', 1.0), ('Kompos / pupuk kandang', 1.0)]),
  ('Tanah : pasir : kompos = 1 : 1 : 1', [('Tanah', 1.0), ('Pasir', 1.0), ('Kompos / pupuk kandang', 1.0)]),
];

class HitungMedia extends StatefulWidget {
  const HitungMedia({super.key});

  @override
  State<HitungMedia> createState() => _HitungMediaState();
}

class _HitungMediaState extends State<HitungMedia> {
  int _wadah = 2; // -1 = pot bulat
  int _campur = 0;
  final _jumlah = TextEditingController(text: '10');
  final _diameter = TextEditingController(text: '30');
  final _tinggi = TextEditingController(text: '25');

  @override
  void dispose() {
    _jumlah.dispose();
    _diameter.dispose();
    _tinggi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final jumlah = bacaAngka(_jumlah.text) ?? 0;
    final w = _wadah >= 0
        ? _wadahUmum[_wadah]
        : _Wadah('Pot bulat', bacaAngka(_diameter.text) ?? 0, bacaAngka(_tinggi.text) ?? 0, pot: true);
    final per = w.liter;
    final total = per * jumlah;
    final resep = _campuran[_campur].$2;
    final bagian = resep.fold(0.0, (a, b) => a + b.$2);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Berapa banyak media yang perlu disiapkan?', style: TextStyle(fontSize: 15, height: 1.4)),
        const SizedBox(height: 14),
        _Pilihan<int>(
          label: 'Wadah',
          nilai: _wadah,
          items: [
            for (var i = 0; i < _wadahUmum.length; i++) DropdownMenuItem(value: i, child: Text(_wadahUmum[i].nama)),
            const DropdownMenuItem(value: -1, child: Text('Pot bulat (isi ukuran sendiri)')),
          ],
          onChanged: (v) => setState(() => _wadah = v ?? 0),
        ),
        if (_wadah < 0) ...[
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: _kolomAngka(_diameter, 'Diameter atas', satuan: 'cm', ubah: () => setState(() {}))),
            const SizedBox(width: 12),
            Expanded(child: _kolomAngka(_tinggi, 'Tinggi', satuan: 'cm', ubah: () => setState(() {}))),
          ]),
        ],
        const SizedBox(height: 12),
        _kolomAngka(_jumlah, 'Jumlah wadah', satuan: 'buah', ubah: () => setState(() {})),
        const SizedBox(height: 12),
        _Pilihan<int>(
          label: 'Campuran',
          nilai: _campur,
          items: [
            for (var i = 0; i < _campuran.length; i++)
              DropdownMenuItem(value: i, child: Text(_campuran[i].$1, overflow: TextOverflow.ellipsis)),
          ],
          onChanged: (v) => setState(() => _campur = v ?? 0),
        ),
        _Hasil(
          [
            ('Isi per wadah', '± ${angka(per)} liter'),
            ('Total media', '± ${angka(total)} liter'),
            for (final (nama, n) in resep) ('  $nama', '± ${angka(total * n / bagian)} liter'),
          ],
          catatan: 'Perkiraan kasar. Ember cat kecil umumnya berisi 5 liter, ember besar sekitar 10–20 liter. '
              'Siapkan sedikit lebih banyak karena media akan menyusut setelah disiram.',
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- takaran pupuk

class HitungLarutan extends StatefulWidget {
  const HitungLarutan({super.key});

  @override
  State<HitungLarutan> createState() => _HitungLarutanState();
}

class _HitungLarutanState extends State<HitungLarutan> {
  final _dosis = TextEditingController(text: '1');
  final _air = TextEditingController(text: '10');
  final _perTanaman = TextEditingController(text: '250');
  bool _cair = false;

  @override
  void dispose() {
    _dosis.dispose();
    _air.dispose();
    _perTanaman.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dosis = bacaAngka(_dosis.text) ?? 0;
    final air = bacaAngka(_air.text) ?? 0;
    final perTanaman = bacaAngka(_perTanaman.text) ?? 0;
    final total = dosis * air;
    final satuan = _cair ? 'ml' : 'gram';
    final cukup = perTanaman > 0 ? (air * 1000 / perTanaman).floor() : 0;
    final sendok = _cair ? total / 15 : total / 10;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Masukkan takaran yang tertulis di label kemasan pupuk (per liter air), lalu jumlah air yang akan dipakai.',
          style: TextStyle(fontSize: 15, height: 1.4),
        ),
        const SizedBox(height: 14),
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Padat (gram)')),
            ButtonSegment(value: true, label: Text('Cair (ml)')),
          ],
          selected: {_cair},
          showSelectedIcon: false,
          onSelectionChanged: (s) => setState(() => _cair = s.first),
        ),
        const SizedBox(height: 12),
        _kolomAngka(_dosis, 'Takaran dari label', satuan: '$satuan / liter', ubah: () => setState(() {})),
        const SizedBox(height: 12),
        _kolomAngka(_air, 'Jumlah air', satuan: 'liter', ubah: () => setState(() {})),
        const SizedBox(height: 12),
        _kolomAngka(_perTanaman, 'Siraman per tanaman', satuan: 'ml', ubah: () => setState(() {})),
        _Hasil(
          [
            ('Pupuk yang dilarutkan', '${angka(total)} $satuan'),
            (_cair ? 'Kira-kira (1 sdm ≈ 15 ml)' : 'Kira-kira (1 sdm ≈ 10 g)', '± ${angka(sendok)} sdm'),
            ('Cukup untuk', '± $cukup tanaman'),
          ],
          catatan: 'Ukuran sendok hanya perkiraan karena berat tiap pupuk berbeda. Bila ada, pakai timbangan atau '
              'gelas takar. Selalu ikuti takaran pada label kemasan.',
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- jarak tanam

class HitungJarak extends StatefulWidget {
  const HitungJarak({super.key});

  @override
  State<HitungJarak> createState() => _HitungJarakState();
}

class _HitungJarakState extends State<HitungJarak> {
  final _panjang = TextEditingController(text: '2');
  final _lebar = TextEditingController(text: '1');
  final _jarak1 = TextEditingController(text: '20');
  final _jarak2 = TextEditingController(text: '20');

  @override
  void dispose() {
    _panjang.dispose();
    _lebar.dispose();
    _jarak1.dispose();
    _jarak2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = (bacaAngka(_panjang.text) ?? 0) * 100;
    final l = (bacaAngka(_lebar.text) ?? 0) * 100;
    final j1 = bacaAngka(_jarak1.text) ?? 0;
    final j2 = bacaAngka(_jarak2.text) ?? 0;
    final perBaris = j1 > 0 ? (p / j1).floor() : 0;
    final baris = j2 > 0 ? (l / j2).floor() : 0;
    final total = perBaris * baris;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Berapa tanaman yang muat di bedeng atau bak tanam?', style: TextStyle(fontSize: 15, height: 1.4)),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _kolomAngka(_panjang, 'Panjang bedeng', satuan: 'm', ubah: () => setState(() {}))),
          const SizedBox(width: 12),
          Expanded(child: _kolomAngka(_lebar, 'Lebar bedeng', satuan: 'm', ubah: () => setState(() {}))),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _kolomAngka(_jarak1, 'Jarak dalam baris', satuan: 'cm', ubah: () => setState(() {}))),
          const SizedBox(width: 12),
          Expanded(child: _kolomAngka(_jarak2, 'Jarak antarbaris', satuan: 'cm', ubah: () => setState(() {}))),
        ]),
        _Hasil(
          [
            ('Tanaman per baris', '$perBaris'),
            ('Jumlah baris', '$baris'),
            ('Total tanaman', '± $total'),
          ],
          catatan: 'Contoh jarak tanam yang umum: sawi/pakcoy 20×20 cm, selada 20×25 cm, bayam ditabur lalu dijarangkan, '
              'cabai/tomat 50×60 cm, terong 60×70 cm.',
        ),
      ],
    );
  }
}
