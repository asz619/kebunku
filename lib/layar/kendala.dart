import 'package:flutter/material.dart';

import '../data/kendala.dart';
import '../data/tanaman.dart';
import '../models.dart';
import '../widgets.dart';
import 'tanaman.dart';

/// Kartu ajakan "Tanaman bermasalah?" untuk Beranda dan Panduan.
class KartuCekKendala extends StatelessWidget {
  final String? tanamanId;
  const KartuCekKendala({super.key, this.tanamanId});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      elevation: 0,
      color: const Color(0xFFFFEBEE),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => bukaCekKendala(context, tanamanId: tanamanId),
        child: const Padding(
          padding: EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(Icons.healing_outlined, color: Color(0xFFC62828), size: 32),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tanaman bermasalah?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('Cari dari gejala: daun kuning, bercak, layu, berlubang, buah busuk…',
                        style: TextStyle(fontSize: 13, height: 1.35)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

void bukaCekKendala(BuildContext context, {String? tanamanId, BagianTanaman? bagian}) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => CekKendala(tanamanId: tanamanId, bagian: bagian)),
  );
}

class CekKendala extends StatefulWidget {
  final String? tanamanId;
  final BagianTanaman? bagian;
  const CekKendala({super.key, this.tanamanId, this.bagian});

  @override
  State<CekKendala> createState() => _CekKendalaState();
}

class _CekKendalaState extends State<CekKendala> {
  BagianTanaman? _bagian;
  String? _tanaman;
  JenisKendala? _jenis;
  String _cari = '';

  @override
  void initState() {
    super.initState();
    _bagian = widget.bagian;
    _tanaman = widget.tanamanId;
  }

  List<Kendala> get _hasil {
    final q = _cari.trim().toLowerCase();
    final hasil = daftarKendala.where((k) {
      if (_bagian != null && !k.bagian.contains(_bagian)) return false;
      if (_jenis != null && k.jenis != _jenis) return false;
      if (_tanaman != null && !k.menyerang(_tanaman!)) return false;
      if (q.isNotEmpty) {
        final teks = [k.nama, k.ringkas, ...k.gejala].join(' ').toLowerCase();
        for (final kata in q.split(RegExp(r'\s+'))) {
          if (!teks.contains(kata)) return false;
        }
      }
      return true;
    }).toList();
    // Kendala yang khusus menyerang tanaman terpilih tampil lebih dulu.
    if (_tanaman != null) {
      hasil.sort((a, b) {
        final x = a.tanaman.contains(_tanaman) ? 0 : 1;
        final y = b.tanaman.contains(_tanaman) ? 0 : 1;
        return x.compareTo(y);
      });
    }
    return hasil;
  }

  Future<void> _pilihTanaman() async {
    final t = await Navigator.push<Tanaman>(
        context, MaterialPageRoute(builder: (_) => const DaftarTanaman(pilih: true)));
    if (t != null) setState(() => _tanaman = t.id);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hasil = _hasil;
    final namaTanaman = _tanaman == null ? null : tanamanById(_tanaman!).nama;
    return Scaffold(
      appBar: AppBar(title: const Text('Cek Kendala Tanaman')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Ketik gejala, misal: daun kuning',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
              ),
              onChanged: (v) => setState(() => _cari = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Text('Bagian mana yang bermasalah?', style: Theme.of(context).textTheme.labelLarge),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 6,
              runSpacing: 2,
              children: [
                ChoiceChip(
                  label: const Text('Semua'),
                  selected: _bagian == null,
                  onSelected: (_) => setState(() => _bagian = null),
                ),
                for (final b in BagianTanaman.values)
                  ChoiceChip(
                    label: Text(b.teks),
                    selected: _bagian == b,
                    onSelected: (_) => setState(() => _bagian = _bagian == b ? null : b),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
            child: Wrap(
              spacing: 6,
              runSpacing: 2,
              children: [
                InputChip(
                  avatar: const Icon(Icons.eco_outlined, size: 18),
                  label: Text(namaTanaman ?? 'Semua tanaman'),
                  onPressed: _pilihTanaman,
                  onDeleted: _tanaman == null ? null : () => setState(() => _tanaman = null),
                ),
                PopupMenuButton<int>(
                  // -1 = semua jenis (nilai null tidak memanggil onSelected).
                  onSelected: (i) => setState(() => _jenis = i < 0 ? null : JenisKendala.values[i]),
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: -1, child: Text('Semua jenis')),
                    for (final j in JenisKendala.values) PopupMenuItem(value: j.index, child: Text(j.teks)),
                  ],
                  child: Chip(
                    avatar: Icon(_jenis?.ikon ?? Icons.filter_list, size: 18),
                    label: Text(_jenis?.teks ?? 'Semua jenis'),
                  ),
                ),
              ],
            ),
          ),
          const KotakKendala(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            child: Text('${hasil.length} kemungkinan', style: TextStyle(color: cs.onSurfaceVariant)),
          ),
          if (hasil.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('Tidak ada yang cocok. Coba kurangi filter atau kata kunci.', textAlign: TextAlign.center),
            ),
          for (final k in hasil) KartuKendala(k),
        ],
      ),
    );
  }
}

/// Peringatan khusus fitur kendala.
class KotakKendala extends StatelessWidget {
  const KotakKendala({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFE082)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 20, color: Color(0xFFF57F17)),
          SizedBox(width: 10),
          Expanded(
            child: Text(disclaimerKendala, style: TextStyle(fontSize: 13, height: 1.4, color: Color(0xFF5D4037))),
          ),
        ],
      ),
    );
  }
}

class KartuKendala extends StatelessWidget {
  final Kendala k;
  const KartuKendala(this.k, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      elevation: 0,
      color: cs.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailKendala(k))),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: k.jenis.warna.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(k.jenis.ikon, color: k.jenis.warna),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(k.nama, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(k.ringkas, style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant, height: 1.3)),
                    const SizedBox(height: 6),
                    LabelKecil(k.jenis.pendek, warna: k.jenis.warna),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailKendala extends StatelessWidget {
  final Kendala k;
  const DetailKendala(this.k, {super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final tanaman = [for (final id in k.tanaman) tanamanById(id)];
    return Scaffold(
      appBar: AppBar(title: Text(k.nama, maxLines: 1, overflow: TextOverflow.ellipsis)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: k.jenis.warna.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(k.jenis.ikon, color: k.jenis.warna, size: 36),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(k.nama, style: tt.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(k.ringkas, style: const TextStyle(height: 1.4)),
                      const SizedBox(height: 8),
                      Wrap(spacing: 6, runSpacing: 4, children: [
                        LabelKecil(k.jenis.teks, warna: k.jenis.warna),
                        for (final b in k.bagian) LabelKecil(b.teks, warna: const Color(0xFF546E7A)),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const KotakKendala(),
          const JudulBagian('Gejala yang terlihat'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([poin(k.gejala)])),
          const JudulBagian('Penyebab'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([p(k.penyebab)])),
          if (k.awas != null)
            Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([awas(k.awas!)])),
          const JudulBagian('Cara mengatasi'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([langkah(k.penanganan)])),
          const JudulBagian('Pencegahan'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: IsiBlok([poin(k.pencegahan)])),
          JudulBagian(tanaman.isEmpty ? 'Tanaman yang sering terkena' : 'Sering menyerang'),
          if (tanaman.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Text('Bisa terjadi pada banyak jenis tanaman.', style: TextStyle(fontSize: 15)),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final t in tanaman)
                    ActionChip(
                      avatar: Text(t.emoji),
                      label: Text(t.nama),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilTanaman(t))),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
