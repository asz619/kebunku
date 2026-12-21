import 'package:flutter/material.dart';

import '../data/kendala.dart';
import '../data/panduan.dart';
import '../data/tanaman.dart';
import '../models.dart';
import '../widgets.dart';
import 'kebun.dart';
import 'kendala.dart';
import 'panduan.dart';

class DaftarTanaman extends StatefulWidget {
  /// Bila true, mengetuk tanaman langsung mengembalikan pilihan (dipakai form tanam).
  final bool pilih;
  const DaftarTanaman({super.key, this.pilih = false});

  @override
  State<DaftarTanaman> createState() => _DaftarTanamanState();
}

class _DaftarTanamanState extends State<DaftarTanaman> {
  String _kategori = '';
  bool _mudahSaja = false;
  String _cari = '';

  @override
  Widget build(BuildContext context) {
    final q = _cari.trim().toLowerCase();
    final hasil = daftarTanaman.where((t) {
      if (_kategori.isNotEmpty && t.kategori != _kategori) return false;
      if (_mudahSaja && t.kesulitan != 1) return false;
      if (q.isNotEmpty && !t.nama.toLowerCase().contains(q) && !t.latin.toLowerCase().contains(q)) return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.pilih ? 'Pilih tanaman' : 'Tanaman')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari tanaman…',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
              ),
              onChanged: (v) => setState(() => _cari = v),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              children: [
                _chip('Semua', _kategori.isEmpty, () => setState(() => _kategori = '')),
                for (final k in semuaKategori) _chip(k, _kategori == k, () => setState(() => _kategori = k)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: const Text('Mudah saja'),
                    selected: _mudahSaja,
                    onSelected: (v) => setState(() => _mudahSaja = v),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? const Center(child: Text('Tanaman tidak ditemukan'))
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: hasil.length,
                    itemBuilder: (_, i) => _kartu(hasil[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String teks, bool aktif, VoidCallback ketuk) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ChoiceChip(label: Text(teks), selected: aktif, onSelected: (_) => ketuk()),
      );

  Widget _kartu(Tanaman t) {
    final cs = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: AvatarTanaman(t),
      title: Text(t.nama, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            LabelKecil(t.teksKesulitan, warna: t.warnaKesulitan),
            LabelKecil('Panen ${t.teksPanen}', warna: cs.primary, ikon: Icons.schedule),
          ],
        ),
      ),
      trailing: Icon(widget.pilih ? Icons.add_circle_outline : Icons.chevron_right),
      onTap: () {
        if (widget.pilih) {
          Navigator.pop(context, t);
        } else {
          Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilTanaman(t)));
        }
      },
    );
  }
}

class ProfilTanaman extends StatelessWidget {
  final Tanaman t;
  const ProfilTanaman(this.t, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(t.nama)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormTanam(awal: t))),
        icon: const Icon(Icons.add),
        label: const Text('Tanam ini'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                AvatarTanaman(t, ukuran: 72),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.nama, style: tt.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                      Text(t.latin,
                          style: TextStyle(fontStyle: FontStyle.italic, color: cs.onSurfaceVariant)),
                      const SizedBox(height: 6),
                      Wrap(spacing: 6, runSpacing: 4, children: [
                        LabelKecil(t.teksKesulitan, warna: t.warnaKesulitan),
                        LabelKecil(t.kategori, warna: cs.secondary),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(t.ringkas, style: const TextStyle(fontSize: 15.5, height: 1.5)),
          ),
          const KotakDisclaimer(),
          Card(
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            elevation: 0,
            color: cs.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Column(
                children: [
                  BarisInfo(Icons.schedule, 'Perkiraan panen pertama',
                      '${t.teksPanen} sejak tanam${t.berulang ? ', lalu bisa dipanen berkali-kali' : ''}'),
                  BarisInfo(Icons.spa_outlined, 'Cara mulai',
                      t.hariSemai > 0 ? '${t.cara.teks} (±${t.hariSemai} hari di persemaian)' : t.cara.teks),
                  BarisInfo(Icons.wb_sunny_outlined, 'Cahaya', t.cahaya),
                  BarisInfo(Icons.water_drop_outlined, 'Air', t.air),
                  BarisInfo(Icons.inventory_2_outlined, 'Wadah', t.wadah),
                  BarisInfo(Icons.layers_outlined, 'Media tanam', t.media),
                  BarisInfo(Icons.science_outlined, 'Pupuk susulan',
                      'Mulai ±${t.pupukMulai} hari setelah tanam, lalu setiap ${t.pupukTiap} hari'),
                ],
              ),
            ),
          ),
          const JudulBagian('Langkah menanam'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([langkah(t.langkah)])),
          const JudulBagian('Pemupukan'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([poin(t.pupuk)])),
          const JudulBagian('Hama & penyakit yang sering muncul'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([poin(t.hama)])),
          for (final k in kendalaKhusus(t.id)) KartuKendala(k),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
            child: OutlinedButton.icon(
              onPressed: () => bukaCekKendala(context, tanamanId: t.id),
              icon: const Icon(Icons.healing_outlined),
              label: Text('Cek kendala ${t.nama} dari gejala'),
            ),
          ),
          const JudulBagian('Tanda siap panen'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([p(t.siapPanen)])),
          if (t.tips.isNotEmpty) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: IsiBlok([for (final x in t.tips) tips(x)]),
            ),
          ],
          const JudulBagian('Baca juga'),
          for (final id in _terkait()) if (panduanById(id) != null) KartuPanduan(panduanById(id)!),
        ],
      ),
    );
  }

  List<String> _terkait() => [
        if (t.cara == CaraMulai.semai) 'semai',
        'benih',
        'pupuk',
        'hama',
      ];
}
