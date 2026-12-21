import 'package:flutter/material.dart';

import '../data/panduan.dart';
import '../data/tanaman.dart';
import '../format.dart';
import '../jadwal.dart';
import '../simpan.dart';
import '../widgets.dart';
import 'kebun.dart';
import 'kendala.dart';
import 'panduan.dart';
import 'tanaman.dart';
import 'tentang.dart';

class Beranda extends StatelessWidget {
  /// Pindah ke tab lain di navigasi bawah.
  final ValueChanged<int> keTab;
  const Beranda({super.key, required this.keTab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KebunKu', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Tentang',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LayarTentang())),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: Simpan.i,
        builder: (context, _) => _isi(context),
      ),
    );
  }

  Widget _isi(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final aktif = Simpan.i.aktif;
    final tugas = [for (final t in aktif) ...Status(t).tugas];
    final hari = hariIni();
    final tip = tipsHarian[(hari.difference(DateTime(hari.year)).inDays) % tipsHarian.length];
    final mudah = daftarTanaman.where((t) => t.kesulitan == 1).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF2E7D32), Color(0xFF558B2F)]),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tglPanjang(hari), style: const TextStyle(color: Colors.white70, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text(
                      aktif.isEmpty ? 'Yuk mulai berkebun di rumah!' : '${aktif.length} tanaman sedang dirawat',
                      style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      aktif.isEmpty
                          ? 'Baca panduan singkat, pilih tanaman yang mudah, lalu catat di Kebunku.'
                          : tugas.isEmpty
                              ? 'Tidak ada jadwal khusus hari ini.'
                              : '${tugas.length} hal perlu dicek hari ini.',
                      style: const TextStyle(color: Colors.white, height: 1.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Text('🪴', style: TextStyle(fontSize: 48)),
            ],
          ),
        ),
        const KotakDisclaimer(),
        const KartuCekKendala(),
        if (aktif.isEmpty) ...[
          const JudulBagian('Langkah pertama'),
          KartuPanduan(pMulai),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormTanam())),
              icon: const Icon(Icons.add),
              label: const Text('Catat tanaman pertama saya'),
            ),
          ),
        ] else ...[
          JudulBagian('Perlu dicek hari ini',
              aksi: TextButton(onPressed: () => keTab(3), child: const Text('Kebunku'))),
          if (tugas.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Tetap cek kelembapan media dengan jari dan periksa balik daun dari hama, ya.',
                style: TextStyle(color: cs.onSurfaceVariant, height: 1.5),
              ),
            ),
          for (final g in tugas) KartuTugas(g),
        ],
        const JudulBagian('Tips hari ini'),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(14)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.tips_and_updates_outlined, color: Color(0xFF2E7D32)),
              const SizedBox(width: 10),
              Expanded(child: Text(tip, style: const TextStyle(fontSize: 15, height: 1.5))),
            ],
          ),
        ),
        JudulBagian('Panduan penting', aksi: TextButton(onPressed: () => keTab(1), child: const Text('Semua'))),
        KartuPanduan(pBenih),
        KartuPanduan(pPupuk),
        KartuPanduan(pMedia),
        JudulBagian('Tanaman mudah untuk pemula',
            aksi: TextButton(onPressed: () => keTab(2), child: const Text('Semua'))),
        SizedBox(
          height: 128,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: mudah.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final t = mudah[i];
              return InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilTanaman(t))),
                child: Container(
                  width: 104,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    children: [
                      AvatarTanaman(t, ukuran: 52),
                      const SizedBox(height: 6),
                      Text(t.nama,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, height: 1.2)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
