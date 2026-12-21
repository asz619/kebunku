import 'package:flutter/material.dart';

import '../data/tanaman.dart';
import '../format.dart';
import '../jadwal.dart';
import '../models.dart';
import '../simpan.dart';
import '../widgets.dart';
import 'kendala.dart';
import 'tanaman.dart';

class DaftarKebun extends StatefulWidget {
  const DaftarKebun({super.key});

  @override
  State<DaftarKebun> createState() => _DaftarKebunState();
}

class _DaftarKebunState extends State<DaftarKebun> {
  bool _arsip = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kebunku')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormTanam())),
        icon: const Icon(Icons.add),
        label: const Text('Tambah tanaman'),
      ),
      body: ListenableBuilder(
        listenable: Simpan.i,
        builder: (context, _) {
          final daftar = _arsip ? Simpan.i.arsip : Simpan.i.aktif;
          return ListView(
            padding: const EdgeInsets.only(bottom: 96),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(value: false, label: Text('Ditanam (${Simpan.i.aktif.length})')),
                    ButtonSegment(value: true, label: Text('Selesai (${Simpan.i.arsip.length})')),
                  ],
                  selected: {_arsip},
                  showSelectedIcon: false,
                  onSelectionChanged: (s) => setState(() => _arsip = s.first),
                ),
              ),
              if (daftar.isEmpty) _kosong(context) else for (final t in daftar) KartuKebun(t),
            ],
          );
        },
      ),
    );
  }

  Widget _kosong(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 48, 32, 0),
      child: Column(
        children: [
          const Text('🪴', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 12),
          Text(
            _arsip ? 'Belum ada tanaman yang selesai.' : 'Belum ada tanaman yang dicatat.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          if (!_arsip)
            Text(
              'Catat tanaman yang Anda tanam. KebunKu akan menghitung umur tanaman, jadwal pupuk, dan perkiraan panen.',
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurfaceVariant, height: 1.5),
            ),
        ],
      ),
    );
  }
}

class KartuKebun extends StatelessWidget {
  final TanamanKu t;
  const KartuKebun(this.t, {super.key});

  @override
  Widget build(BuildContext context) {
    final s = Status(t);
    final cs = Theme.of(context).colorScheme;
    final sisa = s.sisaHariPanen;
    final teksPanen = t.selesai
        ? 'Selesai'
        : s.hariBerjalan < 0
            ? 'Mulai ${relatif(t.mulai)}'
            : sisa > 0
                ? 'Panen ± $sisa hari lagi'
                : (s.profil.berulang && !s.lewatMasaPanen ? 'Dalam masa panen' : 'Sudah waktunya panen');
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      elevation: 0,
      color: cs.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailKebun(t.id))),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                children: [
                  AvatarTanaman(s.profil),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 2),
                        Text(
                          '${s.profil.nama} · ${t.jumlah} tanaman${t.lokasi.isEmpty ? '' : ' · ${t.lokasi}'}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
                        ),
                        const SizedBox(height: 4),
                        Wrap(spacing: 6, runSpacing: 4, children: [
                          LabelKecil(s.fase, warna: s.warnaFase),
                          if (s.hariBerjalan >= 0 && !t.selesai)
                            LabelKecil('Umur ${s.umur} hari', warna: cs.secondary),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
              if (!t.selesai) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(value: s.kemajuan, minHeight: 8),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(teksPanen,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant)),
                    ),
                    if (s.tugas.isNotEmpty)
                      LabelKecil('${s.tugas.length} tugas', warna: const Color(0xFFEF6C00), ikon: Icons.notifications_active_outlined),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================================
// Form tambah / ubah tanaman
// ======================================================================

class FormTanam extends StatefulWidget {
  final Tanaman? awal;
  final TanamanKu? ubah;
  const FormTanam({super.key, this.awal, this.ubah});

  @override
  State<FormTanam> createState() => _FormTanamState();
}

class _FormTanamState extends State<FormTanam> {
  Tanaman? _t;
  late DateTime _mulai;
  late bool _dariSemai;
  final _label = TextEditingController();
  final _jumlah = TextEditingController(text: '1');
  final _lokasi = TextEditingController();
  bool _labelDiubah = false;

  @override
  void initState() {
    super.initState();
    final u = widget.ubah;
    if (u != null) {
      _t = tanamanById(u.tanamanId);
      _mulai = u.mulai;
      _dariSemai = u.dariSemai;
      _label.text = u.label;
      _jumlah.text = '${u.jumlah}';
      _lokasi.text = u.lokasi;
      _labelDiubah = true;
    } else {
      _t = widget.awal;
      _mulai = hariIni();
      _dariSemai = true;
      if (_t != null) _label.text = _t!.nama;
    }
  }

  @override
  void dispose() {
    _label.dispose();
    _jumlah.dispose();
    _lokasi.dispose();
    super.dispose();
  }

  Future<void> _pilihTanaman() async {
    final t = await Navigator.push<Tanaman>(
        context, MaterialPageRoute(builder: (_) => const DaftarTanaman(pilih: true)));
    if (t == null) return;
    setState(() {
      _t = t;
      if (!_labelDiubah) _label.text = t.nama;
    });
  }

  Future<void> _pilihTanggal() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _mulai,
      firstDate: DateTime(2020),
      lastDate: tambahHari(hariIni(), 60),
      helpText: 'Tanggal mulai',
    );
    if (d != null) setState(() => _mulai = tanpaJam(d));
  }

  Future<void> _simpan() async {
    final t = _t;
    if (t == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pilih tanamannya dulu')));
      return;
    }
    final label = _label.text.trim().isEmpty ? t.nama : _label.text.trim();
    final jumlah = int.tryParse(_jumlah.text.trim()) ?? 1;
    final u = widget.ubah;
    final data = TanamanKu(
      id: u?.id ?? Simpan.idBaru(),
      tanamanId: t.id,
      label: label,
      mulai: _mulai,
      dariSemai: t.hariSemai > 0 ? _dariSemai : true,
      jumlah: jumlah < 1 ? 1 : jumlah,
      lokasi: _lokasi.text.trim(),
      selesai: u?.selesai ?? false,
      catatan: u?.catatan,
    );
    await Simpan.i.simpanTanaman(data);
    if (!mounted) return;
    if (u != null) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DetailKebun(data.id)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _t;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(widget.ubah == null ? 'Tambah tanaman' : 'Ubah data tanaman')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Card(
            elevation: 0,
            color: cs.surfaceContainerLow,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              leading: t == null
                  ? CircleAvatar(backgroundColor: cs.primaryContainer, child: const Icon(Icons.eco))
                  : AvatarTanaman(t, ukuran: 44),
              title: Text(t?.nama ?? 'Pilih tanaman'),
              subtitle: Text(t == null ? 'Ketuk untuk memilih dari daftar' : '${t.kategori} · panen ${t.teksPanen}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: _pilihTanaman,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _label,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Nama di catatan',
              hintText: 'Misal: Cabai teras depan',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => _labelDiubah = true,
          ),
          const SizedBox(height: 14),
          if (t != null && t.hariSemai > 0) ...[
            Text('Mulai dari', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 6),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Benih')),
                ButtonSegment(value: false, label: Text('Bibit jadi')),
              ],
              selected: {_dariSemai},
              onSelectionChanged: (s) => setState(() => _dariSemai = s.first),
            ),
            const SizedBox(height: 14),
          ],
          InkWell(
            onTap: _pilihTanggal,
            borderRadius: BorderRadius.circular(4),
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: t != null && t.hariSemai > 0 && _dariSemai
                    ? 'Tanggal menyemai'
                    : t != null && t.hariSemai > 0
                        ? 'Tanggal bibit ditanam'
                        : 'Tanggal tanam',
                border: const OutlineInputBorder(),
                suffixIcon: const Icon(Icons.calendar_month),
              ),
              child: Text(tglPanjang(_mulai)),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              SizedBox(
                width: 130,
                child: TextField(
                  controller: _jumlah,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Jumlah', suffixText: 'tanaman', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _lokasi,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Lokasi (boleh kosong)',
                    hintText: 'Teras, atap…',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
          if (t != null) ...[
            const SizedBox(height: 16),
            _pratinjau(t),
          ],
          const SizedBox(height: 20),
          FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            onPressed: _simpan,
            icon: const Icon(Icons.check),
            label: const Text('Simpan', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }

  Widget _pratinjau(Tanaman t) {
    final s = Status(TanamanKu(
      id: '-',
      tanamanId: t.id,
      label: '',
      mulai: _mulai,
      dariSemai: t.hariSemai > 0 ? _dariSemai : true,
    ));
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Perkiraan jadwal', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          if (s.tglPindah != null) Text('• Pindah tanam: ${tgl(s.tglPindah!)}'),
          Text('• Pupuk susulan pertama: ${tgl(s.tanggalUmur(t.pupukMulai))}'),
          Text('• ${t.berulang ? 'Panen pertama' : 'Panen'}: ${tgl(s.tglPanen)}'),
          const SizedBox(height: 6),
          const Text('Tanggal ini perkiraan. Cuaca, varietas, dan perawatan bisa membuatnya maju atau mundur.',
              style: TextStyle(fontSize: 12.5, color: Color(0xFF5D4037))),
        ],
      ),
    );
  }
}

// ======================================================================
// Detail tanaman di kebun
// ======================================================================

class DetailKebun extends StatelessWidget {
  final String id;
  const DetailKebun(this.id, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Simpan.i,
      builder: (context, _) {
        final t = Simpan.i.cari(id);
        if (t == null) return const Scaffold(body: Center(child: Text('Data tidak ditemukan')));
        return _Detail(t);
      },
    );
  }
}

class _Detail extends StatelessWidget {
  final TanamanKu t;
  const _Detail(this.t);

  @override
  Widget build(BuildContext context) {
    final s = Status(t);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final hari = hariIni();
    final catatanTerbaru = t.catatan.reversed.toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(t.label),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) => _menu(context, v),
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'ubah', child: Text('Ubah data')),
              PopupMenuItem(value: 'selesai', child: Text(t.selesai ? 'Tandai masih ditanam' : 'Tandai selesai')),
              const PopupMenuItem(value: 'profil', child: Text('Lihat panduan tanaman')),
              const PopupMenuItem(value: 'hapus', child: Text('Hapus')),
            ],
          ),
        ],
      ),
      floatingActionButton: t.selesai
          ? null
          : FloatingActionButton.extended(
              onPressed: () => tambahCatatan(context, t),
              icon: const Icon(Icons.edit_note),
              label: const Text('Catat'),
            ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                AvatarTanaman(s.profil, ukuran: 64),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.profil.nama, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      Text('${t.jumlah} tanaman${t.lokasi.isEmpty ? '' : ' · ${t.lokasi}'}',
                          style: TextStyle(color: cs.onSurfaceVariant)),
                      const SizedBox(height: 6),
                      LabelKecil(s.fase, warna: s.warnaFase),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Row(
              children: [
                _angka(context, s.hariBerjalan < 0 ? '-' : '${s.umur}', 'hari umur'),
                _angka(context, s.sisaHariPanen > 0 ? '${s.sisaHariPanen}' : '0', 'hari ke panen'),
                _angka(context, s.totalPanenGram > 0 ? berat(s.totalPanenGram) : '-', 'total panen'),
              ],
            ),
          ),
          if (!t.selesai)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(value: s.kemajuan, minHeight: 10),
              ),
            ),
          if (s.tugas.isNotEmpty) ...[
            const JudulBagian('Perlu dicek hari ini'),
            for (final g in s.tugas) KartuTugas(g, tampilNama: false),
          ],
          const JudulBagian('Perkiraan jadwal'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            elevation: 0,
            color: cs.surfaceContainerLow,
            child: Column(
              children: [
                for (final a in s.agenda)
                  ListTile(
                    dense: true,
                    leading: Icon(a.ikon,
                        color: selisihHari(a.tgl, hari) >= 0 ? cs.primary : cs.onSurfaceVariant.withValues(alpha: 0.6)),
                    title: Text(a.judul,
                        style: TextStyle(
                          fontSize: 14.5,
                          color: selisihHari(a.tgl, hari) > 0 ? cs.onSurfaceVariant : null,
                        )),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(tgl(a.tgl), style: const TextStyle(fontSize: 13)),
                        Text(relatif(a.tgl), style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 6, 20, 0),
            child: Text(
              'Jadwal dihitung dari tanggal mulai dan profil umum tanaman. Sesuaikan dengan kondisi tanaman Anda.',
              style: TextStyle(fontSize: 12.5, color: Color(0xFF6D6D6D)),
            ),
          ),
          if (!t.selesai) KartuCekKendala(tanamanId: t.tanamanId),
          JudulBagian('Catatan (${t.catatan.length})'),
          if (t.catatan.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text('Belum ada catatan. Ketuk "Catat" untuk mencatat penyiraman, pemupukan, hama, atau panen.',
                  style: TextStyle(color: cs.onSurfaceVariant, height: 1.5)),
            ),
          for (final c in catatanTerbaru)
            ListTile(
              leading: CircleAvatar(
                backgroundColor: c.jenis.warna.withValues(alpha: 0.12),
                child: Icon(c.jenis.ikon, color: c.jenis.warna, size: 20),
              ),
              title: Text(c.jenis == JenisCatatan.panen && c.gram != null
                  ? 'Panen ${berat(c.gram!)}'
                  : c.jenis.teks),
              subtitle: Text([tgl(c.tgl), if (c.teks.isNotEmpty) c.teks].join(' · ')),
              onLongPress: () => _hapusCatatan(context, c),
            ),
          if (t.catatan.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Text('Tekan lama sebuah catatan untuk menghapusnya.',
                  style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
            ),
        ],
      ),
    );
  }

  Widget _angka(BuildContext context, String nilai, String ket) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Text(nilai, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(ket, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  Future<void> _menu(BuildContext context, String v) async {
    switch (v) {
      case 'ubah':
        Navigator.push(context, MaterialPageRoute(builder: (_) => FormTanam(ubah: t)));
      case 'selesai':
        await Simpan.i.aturSelesai(t, !t.selesai);
      case 'profil':
        Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilTanaman(tanamanById(t.tanamanId))));
      case 'hapus':
        final ya = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: const Text('Hapus tanaman ini?'),
            content: Text('"${t.label}" beserta ${t.catatan.length} catatannya akan dihapus dari HP ini.'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
              FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Hapus')),
            ],
          ),
        );
        if (ya == true) {
          await Simpan.i.hapusTanaman(t.id);
          if (context.mounted) Navigator.pop(context);
        }
    }
  }

  Future<void> _hapusCatatan(BuildContext context, Catatan c) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Hapus catatan ini?'),
        content: Text('${c.jenis.teks}, ${tgl(c.tgl)}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (ya == true) await Simpan.i.hapusCatatan(t, c.id);
  }
}

/// Kartu tugas dengan tombol cepat "Sudah" yang langsung membuat catatan.
class KartuTugas extends StatelessWidget {
  final Tugas g;
  final bool tampilNama;
  const KartuTugas(this.g, {super.key, this.tampilNama = true});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final profil = tanamanById(g.t.tanamanId);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 0,
      color: g.jenis.warna.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: tampilNama
            ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailKebun(g.t.id)))
            : null,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
          child: Row(
            children: [
              tampilNama
                  ? AvatarTanaman(profil, ukuran: 42)
                  : Icon(g.jenis.ikon, color: g.jenis.warna, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tampilNama ? '${g.judul} · ${g.t.label}' : g.judul,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(g.ket,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant, height: 1.3)),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => tambahCatatan(context, g.t, jenis: g.jenis),
                child: Text(g.jenis == JenisCatatan.panen ? 'Catat' : 'Sudah'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Lembar bawah untuk menambah catatan.
Future<void> tambahCatatan(BuildContext context, TanamanKu t, {JenisCatatan? jenis}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _FormCatatan(t, jenis ?? JenisCatatan.siram),
  );
}

class _FormCatatan extends StatefulWidget {
  final TanamanKu t;
  final JenisCatatan jenisAwal;
  const _FormCatatan(this.t, this.jenisAwal);

  @override
  State<_FormCatatan> createState() => _FormCatatanState();
}

class _FormCatatanState extends State<_FormCatatan> {
  late JenisCatatan _jenis = widget.jenisAwal;
  DateTime _tgl = hariIni();
  final _teks = TextEditingController();
  final _gram = TextEditingController();

  @override
  void dispose() {
    _teks.dispose();
    _gram.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    final g = _jenis == JenisCatatan.panen ? bacaAngka(_gram.text) : null;
    await Simpan.i.tambahCatatan(
      widget.t,
      Catatan(id: Simpan.idBaru(), tgl: _tgl, jenis: _jenis, teks: _teks.text.trim(), gram: g),
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Catatan untuk ${widget.t.label}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final j in JenisCatatan.values)
                  ChoiceChip(
                    avatar: Icon(j.ikon, size: 18, color: j.warna),
                    label: Text(j.teks),
                    selected: _jenis == j,
                    onSelected: (_) => setState(() => _jenis = j),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_month),
              title: Text(tglPanjang(_tgl)),
              trailing: const Text('Ubah'),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: _tgl,
                  firstDate: DateTime(2020),
                  lastDate: hariIni(),
                );
                if (d != null) setState(() => _tgl = tanpaJam(d));
              },
            ),
            if (_jenis == JenisCatatan.panen) ...[
              TextField(
                controller: _gram,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Berat hasil panen (boleh kosong)',
                  suffixText: 'gram',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: _teks,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(
                labelText: 'Keterangan (boleh kosong)',
                hintText: switch (_jenis) {
                  JenisCatatan.pupuk => 'Misal: NPK dikocor 250 ml per tanaman',
                  JenisCatatan.hama => 'Misal: kutu daun di pucuk, disemprot air sabun',
                  JenisCatatan.panen => 'Misal: petik pertama',
                  _ => '',
                },
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              onPressed: _simpan,
              child: const Text('Simpan catatan'),
            ),
          ],
        ),
      ),
    );
  }
}
