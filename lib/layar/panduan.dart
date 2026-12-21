import 'package:flutter/material.dart';

import '../data/panduan.dart';
import '../models.dart';
import '../simpan.dart';
import '../widgets.dart';
import 'kendala.dart';

class DaftarPanduan extends StatelessWidget {
  const DaftarPanduan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Panduan Bertani')),
      body: ListenableBuilder(
        listenable: Simpan.i,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const KotakDisclaimer(),
            const KartuCekKendala(),
            for (final k in semuaKelompok) ...[
              JudulBagian(k.judul),
              for (final p in k.daftar) KartuPanduan(p),
            ],
          ],
        ),
      ),
    );
  }
}

class KartuPanduan extends StatelessWidget {
  final Panduan p;
  const KartuPanduan(this.p, {super.key});

  @override
  Widget build(BuildContext context) {
    final dibaca = Simpan.i.panduanDibaca.contains(p.id);
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      elevation: 0,
      color: cs.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => bukaPanduan(context, p),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: p.warna.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(p.ikon, color: p.warna),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.judul, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(p.ringkas,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant, height: 1.3)),
                    const SizedBox(height: 4),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Icon(Icons.schedule, size: 13, color: cs.onSurfaceVariant),
                        const SizedBox(width: 3),
                        Text('${p.menitBaca} menit baca',
                            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                        if (dibaca) ...[
                          const SizedBox(width: 10),
                          Icon(Icons.check_circle, size: 13, color: cs.primary),
                          const SizedBox(width: 3),
                          Text('Sudah dibaca', style: TextStyle(fontSize: 12, color: cs.primary)),
                        ],
                      ],
                    ),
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

void bukaPanduan(BuildContext context, Panduan p) {
  Navigator.push(context, MaterialPageRoute(builder: (_) => BacaPanduan(p)));
}

class BacaPanduan extends StatefulWidget {
  final Panduan p;
  const BacaPanduan(this.p, {super.key});

  @override
  State<BacaPanduan> createState() => _BacaPanduanState();
}

class _BacaPanduanState extends State<BacaPanduan> {
  @override
  void initState() {
    super.initState();
    Simpan.i.tandaiDibaca(widget.p.id);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    final semua = semuaPanduan;
    final idx = semua.indexWhere((x) => x.id == p.id);
    final berikut = idx >= 0 && idx < semua.length - 1 ? semua[idx + 1] : null;
    return Scaffold(
      appBar: AppBar(title: Text(p.judul, maxLines: 1, overflow: TextOverflow.ellipsis)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: p.warna.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(p.ikon, color: p.warna, size: 36),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.judul,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(p.ringkas, style: const TextStyle(height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const KotakDisclaimer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
            child: IsiBlok(p.isi),
          ),
          if (berikut != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                onPressed: () => Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => BacaPanduan(berikut))),
                icon: const Icon(Icons.arrow_forward),
                label: Text('Berikutnya: ${berikut.judul}', maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ),
        ],
      ),
    );
  }
}
