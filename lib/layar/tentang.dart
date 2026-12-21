import 'package:flutter/material.dart';

import '../data/panduan.dart';
import '../simpan.dart';

const versiAplikasi = '1.0.0';

/// Penjelasan lengkap disclaimer. Bila [pertama] true, tampil saat aplikasi pertama dibuka
/// dan pengguna harus menekan "Saya mengerti" untuk lanjut.
class LayarDisclaimer extends StatelessWidget {
  final bool pertama;
  const LayarDisclaimer({super.key, this.pertama = false});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isi = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        if (pertama) ...[
          const SizedBox(height: 24),
          Center(
            child: Container(
              width: 84,
              height: 84,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: cs.primaryContainer, shape: BoxShape.circle),
              child: const Text('🌱', style: TextStyle(fontSize: 44)),
            ),
          ),
          const SizedBox(height: 16),
          Text('Selamat datang di KebunKu',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('Teman belajar bertani di rumah untuk pemula.',
              textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(height: 24),
        ],
        Row(
          children: [
            const Icon(Icons.info_outline, color: Color(0xFFF57F17)),
            const SizedBox(width: 8),
            Expanded(
              child: Text('Sebelum mulai, mohon dibaca',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final t in disclaimerPanjang)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 7, right: 10),
                  child: Icon(Icons.circle, size: 7, color: Color(0xFFF57F17)),
                ),
                Expanded(child: Text(t, style: const TextStyle(fontSize: 15.5, height: 1.55))),
              ],
            ),
          ),
      ],
    );

    if (!pertama) {
      return Scaffold(appBar: AppBar(title: const Text('Tentang panduan ini')), body: isi);
    }
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Expanded(child: isi),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                    onPressed: () async {
                      await Simpan.i.setuju();
                      if (context.mounted) Navigator.pop(context);
                    },
                    child: const Text('Saya mengerti', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LayarTentang extends StatelessWidget {
  const LayarTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang KebunKu')),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          const Center(child: Text('🌱', style: TextStyle(fontSize: 48))),
          const SizedBox(height: 8),
          Center(
            child: Text('KebunKu',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          ),
          Center(child: Text('Versi $versiAplikasi', style: TextStyle(color: cs.onSurfaceVariant))),
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 12, 24, 8),
            child: Text(
              'Panduan dan catatan bertani skala rumahan untuk pemula: memilih benih, media tanam, pupuk, '
              'menyiram, mengatasi hama, sampai panen.',
              textAlign: TextAlign.center,
              style: TextStyle(height: 1.5),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Tentang panduan ini (disclaimer)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LayarDisclaimer())),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Kebijakan privasi'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LayarPrivasi())),
          ),
          ListTile(
            leading: Icon(Icons.delete_outline, color: cs.error),
            title: Text('Hapus semua catatan kebun', style: TextStyle(color: cs.error)),
            subtitle: const Text('Data hanya tersimpan di HP ini'),
            onTap: () => _hapusSemua(context),
          ),
        ],
      ),
    );
  }

  Future<void> _hapusSemua(BuildContext context) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus semua catatan?'),
        content: const Text('Semua tanaman dan catatan di Kebunku akan dihapus dari HP ini dan tidak bisa dikembalikan.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(c).colorScheme.error),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ya != true) return;
    await Simpan.i.hapusSemua();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Semua catatan sudah dihapus')));
    }
  }
}

class LayarPrivasi extends StatelessWidget {
  const LayarPrivasi({super.key});

  static const _isi = [
    ['Data yang Anda masukkan',
      'Catatan kebun (nama tanaman, tanggal tanam, catatan perawatan, hasil panen) hanya disimpan di HP Anda.'],
    ['Tidak ada pengiriman data',
      'KebunKu bekerja tanpa internet dan tidak mengirim data apa pun ke server. Kami tidak mengumpulkan nama, '
          'nomor telepon, lokasi, atau data pribadi lainnya.'],
    ['Iklan dan pelacakan', 'Aplikasi ini tidak menampilkan iklan dan tidak memakai pelacak pihak ketiga.'],
    ['Penghapusan data',
      'Anda bisa menghapus semua catatan dari halaman Tentang, atau dengan menghapus instalan aplikasi.'],
    ['Anak-anak', 'Aplikasi ini tidak ditujukan khusus untuk anak-anak.'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kebijakan privasi')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          for (final b in _isi) ...[
            Text(b[0], style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(b[1], style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}
