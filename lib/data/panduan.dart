import 'package:flutter/material.dart';

import '../models.dart';

/// Disclaimer yang tampil saat pertama kali aplikasi dibuka, di setiap panduan, dan di halaman Tentang.
const disclaimerSingkat =
    'Panduan ini adalah salah satu metode bertani rumahan. Masih banyak metode lain yang dipakai orang lain, '
    'yang mungkin berbeda dengan metode di sini.';

const disclaimerPanjang = [
  'Panduan, jadwal, dan angka di aplikasi KebunKu adalah salah satu metode bertani skala rumahan yang umum dipakai. '
      'Masih banyak metode lain yang digunakan orang lain, yang mungkin berbeda dengan metode di sini, dan bisa sama baiknya.',
  'Hasil bertani dipengaruhi iklim, ketinggian tempat, musim, varietas benih, dan cara merawat. Karena itu umur panen, '
      'takaran pupuk, dan jadwal di aplikasi ini adalah perkiraan, bukan kepastian.',
  'Selalu baca dan ikuti petunjuk pada label kemasan benih, pupuk, dan pestisida. Petunjuk pada label lebih diutamakan '
      'daripada angka umum di aplikasi ini.',
  'Bila ragu, tanyakan kepada penyuluh pertanian (BPP) setempat, toko pertanian, atau petani berpengalaman di sekitar Anda '
      'yang lebih memahami kondisi daerah Anda.',
];

const _hijau = Color(0xFF2E7D32);
const _coklat = Color(0xFF795548);
const _biru = Color(0xFF1565C0);
const _oranye = Color(0xFFEF6C00);
const _merah = Color(0xFFC62828);
const _ungu = Color(0xFF6A1B9A);
const _teal = Color(0xFF00796B);

final pMulai = Panduan(
  id: 'mulai',
  judul: 'Mulai dari Sini: 7 Langkah Pertama',
  ringkas: 'Urutan langkah untuk Anda yang baru pertama kali menanam di rumah.',
  ikon: Icons.flag_outlined,
  warna: _hijau,
  menitBaca: 4,
  isi: [
    p('Bertani di rumah tidak harus punya lahan luas. Teras, pagar, atap dak, atau halaman sempit pun bisa menghasilkan sayur untuk dapur sendiri. Kuncinya: mulai kecil, amati, lalu tambah sedikit demi sedikit.'),
    langkah([
      'Cari tempat yang kena sinar matahari langsung minimal 4–6 jam sehari. Ini syarat paling penting. Lihat panduan "Memilih Lokasi & Cahaya".',
      'Pilih 2–3 jenis tanaman yang mudah dan cepat panen dulu, misalnya kangkung, bayam, sawi, atau daun bawang. Tanaman yang mudah ditandai label "Mudah" di menu Tanaman.',
      'Siapkan wadah: polybag, pot, atau barang bekas yang diberi lubang di bagian bawah.',
      'Siapkan media tanam yang gembur, misalnya campuran tanah, kompos, dan sekam.',
      'Siapkan benih atau bibit yang baik. Baca panduan "Memilih Benih & Bibit".',
      'Tanam, lalu catat tanggalnya di menu Kebunku agar aplikasi bisa menghitung jadwal pupuk dan perkiraan panen.',
      'Amati tanaman setiap hari, cukup 5 menit: cek kelembapan media, warna daun, dan ada tidaknya hama.',
    ]),
    tips('Mulailah dengan 5–10 polybag saja. Lebih baik sedikit tapi terawat daripada banyak lalu terbengkalai.'),
    sub('Perlengkapan dasar'),
    poin([
      'Wadah tanam (polybag/pot) dan tray atau gelas bekas untuk menyemai.',
      'Media tanam: tanah, kompos atau pupuk kandang matang, sekam bakar/mentah.',
      'Gembor atau botol bekas yang tutupnya dilubangi untuk menyiram.',
      'Sekop kecil, gunting, tali, dan bambu/kayu untuk ajir.',
      'Semprotan (sprayer) kecil.',
    ]),
    awas('Jangan langsung membeli banyak pupuk dan obat-obatan. Untuk awal, kompos dan perawatan rutin sudah cukup.'),
  ],
);

final pLokasi = Panduan(
  id: 'lokasi',
  judul: 'Memilih Lokasi & Cahaya',
  ringkas: 'Berapa jam matahari yang dibutuhkan dan cara mengamati lokasi di rumah.',
  ikon: Icons.wb_sunny_outlined,
  warna: _oranye,
  menitBaca: 3,
  isi: [
    p('Tanaman membuat makanannya sendiri dengan bantuan sinar matahari. Tanaman yang kurang cahaya akan tumbuh kurus memanjang, pucat, dan sulit berbuah.'),
    sub('Kebutuhan cahaya secara umum'),
    poin([
      'Sayur buah (cabai, tomat, terong, timun): matahari penuh, minimal 6 jam.',
      'Sayur daun (kangkung, bayam, sawi): 4–6 jam.',
      'Selada, seledri, mint: 3–5 jam, lebih suka matahari pagi dan teduh di siang terik.',
      'Jahe dan kunyit: tahan teduh sebagian.',
    ]),
    sub('Cara mengamati lokasi'),
    langkah([
      'Pada hari libur, lihat lokasi calon kebun setiap 2 jam dari pagi sampai sore.',
      'Catat jam berapa saja tempat itu terkena sinar matahari langsung (bukan hanya terang).',
      'Matahari pagi (sekitar jam 7–11) paling baik untuk tanaman.',
      'Bila cahaya kurang dari 4 jam, pilih tanaman yang tahan teduh atau pindahkan pot ke tempat lain.',
    ]),
    sub('Hal lain yang perlu diperhatikan'),
    poin([
      'Dekat dengan sumber air agar menyiram tidak merepotkan.',
      'Tidak terkena angin terlalu kencang (misalnya di atap tanpa pelindung).',
      'Aman dari ayam, kucing, atau hewan peliharaan yang suka mengais.',
      'Lantai yang memantulkan panas (keramik, beton) bisa membuat pot cepat kering di siang hari. Alasi dengan papan atau rak.',
    ]),
    tips('Di dataran rendah yang sangat panas, paranet (jaring peneduh) 50% di atas sayur daun bisa mengurangi layu di siang hari.'),
  ],
);

final pWadah = Panduan(
  id: 'wadah',
  judul: 'Wadah Tanam: Polybag, Pot & Barang Bekas',
  ringkas: 'Ukuran wadah yang cocok untuk tiap jenis tanaman dan pentingnya lubang air.',
  ikon: Icons.inventory_2_outlined,
  warna: _coklat,
  menitBaca: 3,
  isi: [
    p('Wadah apa pun bisa dipakai asal cukup besar untuk akar dan punya lubang pembuangan air di bagian bawah.'),
    sub('Pilihan wadah'),
    poin([
      'Polybag: murah, ringan, mudah dipindah. Pilih yang tebal agar tahan beberapa musim.',
      'Pot plastik atau tanah liat: lebih awet dan rapi. Pot tanah liat lebih sejuk tapi media cepat kering.',
      'Barang bekas: ember cat, galon, jeriken, botol air mineral besar, kotak styrofoam, karung.',
      'Bedeng atau bak tanam: cocok untuk sayur daun yang ditanam rapat.',
    ]),
    sub('Ukuran yang disarankan'),
    poin([
      'Sayur daun (kangkung, bayam, sawi, pakcoy, selada): kedalaman 15–20 cm, polybag 25×25 cm.',
      'Bumbu (daun bawang, kemangi, seledri, mint): polybag 25×25 cm atau pot diameter 20 cm.',
      'Cabai rawit, tomat, timun: polybag 35×35 cm.',
      'Cabai besar, terong, jahe, kunyit: polybag 40×40 cm atau lebih.',
    ]),
    awas('Wadah tanpa lubang akan membuat air tergenang dan akar membusuk. Buat 4–8 lubang di dasar dan sisi bawah wadah.'),
    tips('Ukuran polybag biasanya ditulis lebar × tinggi saat masih terlipat. Polybag 35×35 cm berisi kira-kira 10–12 liter media. Hitung kebutuhan media di menu Alat.'),
  ],
);

final pMedia = Panduan(
  id: 'media',
  judul: 'Media Tanam yang Gembur & Subur',
  ringkas: 'Campuran tanah, kompos, dan sekam, serta cara menyiapkannya.',
  ikon: Icons.layers_outlined,
  warna: _coklat,
  menitBaca: 4,
  isi: [
    p('Media tanam yang baik itu gembur (akar mudah menembus), bisa menahan air tetapi tidak becek, dan mengandung bahan organik sebagai makanan tanaman.'),
    sub('Bahan-bahan umum'),
    poin([
      'Tanah: pilih tanah lapisan atas (topsoil) yang gembur dan kehitaman. Hindari tanah liat padat atau tanah bekas bangunan.',
      'Kompos atau pupuk kandang matang: sumber hara dan membuat media gembur.',
      'Sekam padi (mentah atau bakar): membuat media ringan dan berongga sehingga air mudah mengalir.',
      'Cocopeat (serbuk sabut kelapa): menahan air, cocok untuk persemaian.',
      'Pasir: untuk tanah yang terlalu liat, atau tanaman umbi seperti bawang merah.',
    ]),
    sub('Contoh campuran (perbandingan volume)'),
    poin([
      'Serbaguna: tanah : kompos/pupuk kandang : sekam = 1 : 1 : 1.',
      'Tanah sudah subur: tanah : kompos = 2 : 1.',
      'Persemaian: kompos halus : cocopeat (atau sekam bakar) = 1 : 1, diayak.',
      'Bawang merah: tanah : pasir : kompos = 1 : 1 : 1.',
    ]),
    sub('Cara menyiapkan'),
    langkah([
      'Hancurkan gumpalan tanah dan buang batu, plastik, serta akar rumput.',
      'Campur semua bahan sampai rata. Bila ingin, tambahkan segenggam kapur dolomit per 10 liter media untuk tanah yang asam.',
      'Basahi sedikit sampai lembap seperti tanah yang bisa dikepal tapi mudah hancur lagi.',
      'Diamkan 1–2 minggu (terutama bila memakai pupuk kandang) sambil ditutup terpal atau karung agar bahan menyatu.',
      'Masukkan ke wadah, sisakan 2–3 cm dari bibir wadah agar air siraman tidak tumpah.',
    ]),
    awas('Pupuk kandang yang belum matang (masih bau menyengat dan terasa panas) bisa membuat akar tanaman terbakar. Pakai yang sudah matang: berwarna gelap, gembur, dan tidak berbau menyengat.'),
    tips('Media bekas tanam bisa dipakai lagi: jemur di bawah matahari beberapa hari, buang sisa akar, lalu tambahkan kompos baru sebelum dipakai.'),
  ],
);

final pBenih = Panduan(
  id: 'benih',
  judul: 'Memilih Benih & Bibit',
  ringkas: 'Cara membaca label benih, memilih bibit sehat, dan menguji daya tumbuh.',
  ikon: Icons.grain,
  warna: _hijau,
  menitBaca: 5,
  isi: [
    p('Benih yang baik adalah setengah dari keberhasilan. Benih yang jelek akan sulit tumbuh, walaupun perawatannya sudah benar.'),
    sub('Benih atau bibit?'),
    poin([
      'Benih: biji yang akan disemai. Lebih murah dan pilihannya banyak, tapi perlu waktu dan ketelatenan menyemai.',
      'Bibit: tanaman muda siap tanam (misalnya bibit cabai di polybag kecil). Lebih cepat dan praktis untuk pemula, harganya lebih mahal.',
      'Stek/anakan/umbi: potongan tanaman (daun bawang, serai, mint, jahe, bawang merah) yang bisa langsung ditanam.',
    ]),
    sub('Membaca label kemasan benih'),
    poin([
      'Nama varietas: pilih yang sesuai dengan dataran tempat Anda (rendah, menengah, atau tinggi). Biasanya tertulis di kemasan.',
      'Tanggal kedaluwarsa / akhir masa edar: pilih yang masih lama.',
      'Daya tumbuh (daya kecambah): semakin tinggi semakin baik, umumnya di atas 80%.',
      'Kemurnian benih dan nomor sertifikasi/label dari lembaga resmi.',
      'Kemasan masih tersegel rapat dan tidak lembap.',
    ]),
    sub('Hibrida (F1) atau lokal/non-hibrida?'),
    poin([
      'Hibrida (F1): umumnya hasil lebih banyak dan seragam, tetapi biji dari hasil panennya tidak bisa ditanam ulang dengan hasil yang sama.',
      'Lokal/non-hibrida (OP): bisa disimpan bijinya untuk ditanam lagi, harga lebih murah, biasanya lebih tahan kondisi setempat.',
      'Untuk pemula, keduanya sama-sama bisa dipakai. Yang lebih penting adalah benih masih baru dan disimpan dengan benar.',
    ]),
    sub('Ciri bibit yang sehat'),
    poin([
      'Batang tegak, kokoh, dan tidak terlalu kurus memanjang.',
      'Daun hijau segar, tidak keriting, tidak berbercak, dan tidak ada kutu di balik daun.',
      'Punya 3–5 daun sejati.',
      'Akar putih dan banyak bila polybag kecilnya dibuka, tidak cokelat atau busuk.',
    ]),
    sub('Uji daya tumbuh sendiri (uji tisu)'),
    langkah([
      'Ambil 10 butir benih.',
      'Letakkan di atas tisu atau kain yang dibasahi, lalu lipat.',
      'Masukkan ke wadah tertutup dan simpan di tempat gelap bersuhu ruang.',
      'Hitung yang berkecambah setelah 3–7 hari (cabai dan seledri bisa lebih lama).',
      'Bila 8 dari 10 berkecambah, daya tumbuhnya ±80%, termasuk baik.',
    ]),
    sub('Menyimpan sisa benih'),
    poin([
      'Lipat dan rekatkan kemasan, lalu masukkan ke toples atau plastik klip yang rapat.',
      'Simpan di tempat sejuk dan kering. Menambahkan sachet silika gel membantu menjaga kering.',
      'Tulis tanggal dibuka di kemasan.',
    ]),
    tips('Benih sisa yang sudah lama tetap bisa dicoba, tapi tabur lebih banyak dari biasanya karena daya tumbuhnya menurun.'),
  ],
);

final pSemai = Panduan(
  id: 'semai',
  judul: 'Cara Menyemai & Pindah Tanam',
  ringkas: 'Dari benih menjadi bibit, lalu memindahkannya ke wadah tanam.',
  ikon: Icons.spa_outlined,
  warna: _hijau,
  menitBaca: 4,
  isi: [
    p('Menyemai berarti menumbuhkan benih di wadah kecil sampai menjadi bibit, sebelum dipindah ke wadah besar. Cara ini dipakai untuk cabai, tomat, terong, sawi, pakcoy, selada, seledri, dan kemangi.'),
    sub('Menyemai'),
    langkah([
      'Siapkan wadah semai: tray semai, gelas plastik bekas yang dilubangi, atau nampan.',
      'Isi dengan media semai yang halus dan lembap (misalnya kompos halus + cocopeat).',
      'Buat lubang sedalam kira-kira 2–3 kali ukuran benih. Benih yang sangat kecil (bayam, selada) cukup ditabur di permukaan.',
      'Masukkan 1–2 benih per lubang, tutup tipis, lalu semprot air sampai lembap.',
      'Tutup dengan karung basah atau plastik (beri lubang udara) dan simpan di tempat teduh sampai benih berkecambah.',
      'Begitu kecambah muncul, buka penutup dan pindahkan ke tempat yang terkena matahari pagi agar bibit tidak kurus memanjang.',
    ]),
    sub('Merawat bibit'),
    poin([
      'Siram dengan semprotan halus, pagi atau sore. Media lembap, bukan becek.',
      'Bila dalam satu lubang tumbuh dua, potong yang lebih lemah dengan gunting (jangan dicabut agar akar tetangganya tidak rusak).',
      'Biasakan bibit dengan sinar matahari secara bertahap beberapa hari sebelum dipindah.',
    ]),
    sub('Pindah tanam'),
    langkah([
      'Bibit siap dipindah saat punya 3–5 daun sejati (bukan daun lembaga yang pertama muncul).',
      'Siram bibit dan wadah tanam terlebih dahulu.',
      'Lakukan sore hari agar bibit tidak langsung kepanasan.',
      'Keluarkan bibit bersama gumpalan medianya, jangan menarik batangnya.',
      'Tanam di lubang yang sudah disiapkan, tekan pelan media di sekitarnya, lalu siram.',
      'Letakkan di tempat agak teduh 2–3 hari, kemudian pindahkan ke tempat yang terkena matahari.',
    ]),
    awas('Bibit layu sehari setelah dipindah itu wajar. Bila layu terus lebih dari 3 hari, kemungkinan akar rusak atau media terlalu basah/kering.'),
    tips('Catat tanggal pindah tanam di menu Kebunku, supaya jadwal pupuk susulan bisa dihitung.'),
  ],
);

final pPupuk = Panduan(
  id: 'pupuk',
  judul: 'Memilih & Memakai Pupuk',
  ringkas: 'Pupuk organik dan kimia, arti angka N-P-K, dan cara memberinya.',
  ikon: Icons.science_outlined,
  warna: _coklat,
  menitBaca: 6,
  isi: [
    p('Pupuk adalah tambahan makanan untuk tanaman. Media yang sudah subur dengan kompos sering kali sudah cukup untuk sayur daun. Pupuk tambahan dibutuhkan terutama untuk tanaman yang lama dan berbuah banyak.'),
    sub('Pupuk organik'),
    poin([
      'Kompos: dari sisa sayur, daun, dan bahan organik yang sudah terurai. Memperbaiki struktur tanah.',
      'Pupuk kandang: kotoran kambing, sapi, atau ayam yang sudah matang. Kotoran ayam lebih "panas" (kuat), pakai lebih sedikit.',
      'Kascing: bekas kotoran cacing, halus dan aman untuk persemaian.',
      'Pupuk organik cair (POC): bisa dibeli atau dibuat sendiri dari fermentasi sisa sayur/buah. Selalu diencerkan sebelum dipakai.',
    ]),
    sub('Pupuk anorganik (kimia)'),
    poin([
      'NPK: berisi tiga unsur utama sekaligus. Contoh NPK 16-16-16 artinya kandungan N, P, dan K masing-masing 16%.',
      'Urea (unsur N): membuat daun hijau dan subur. Dosisnya kecil saja karena mudah berlebihan.',
      'SP-36/TSP (unsur P): membantu akar dan pembungaan.',
      'KCl/ZK (unsur K): memperkuat tanaman dan memperbaiki kualitas buah atau umbi.',
      'Dolomit (kalsium & magnesium): menaikkan pH tanah asam dan mencegah busuk ujung buah.',
    ]),
    sub('Memahami N, P, K'),
    poin([
      'N (nitrogen): untuk daun dan batang. Penting untuk sayur daun.',
      'P (fosfor): untuk akar, bunga, dan buah.',
      'K (kalium): untuk kekuatan tanaman, rasa buah, dan umbi.',
    ]),
    p('Sederhananya: sayur daun lebih butuh N, sedangkan sayur buah butuh pupuk seimbang saat masih kecil, lalu lebih banyak P dan K saat mulai berbunga.'),
    sub('Pupuk dasar dan pupuk susulan'),
    poin([
      'Pupuk dasar: diberikan saat menyiapkan media, biasanya kompos/pupuk kandang (dan dolomit bila perlu).',
      'Pupuk susulan: diberikan rutin setelah tanaman tumbuh, sesuai jadwal di menu Kebunku.',
    ]),
    sub('Cara memberi pupuk'),
    poin([
      'Kocor: pupuk dilarutkan di air, lalu disiramkan ke media di sekitar tanaman. Cara paling aman untuk pemula.',
      'Tabur/benam: pupuk butiran ditaburkan melingkar 5–10 cm dari batang lalu ditutup media, kemudian disiram.',
      'Semprot daun: pupuk daun disemprotkan pagi hari dengan dosis sangat encer sesuai label.',
    ]),
    p('Sebagai gambaran, salah satu takaran kocor NPK yang umum dipakai pekebun rumahan adalah sekitar 1 sendok makan (±10 gram) NPK dilarutkan dalam 10 liter air, lalu disiramkan 200–250 ml per tanaman setiap 7–10 hari. Takaran ini hanya contoh. Ikuti takaran pada label pupuk yang Anda pakai.'),
    awas('Lebih baik sedikit tapi rutin daripada banyak sekaligus. Pupuk berlebihan membuat ujung daun cokelat terbakar, tanaman layu, bahkan mati. Jangan menaburkan pupuk menempel ke batang atau daun.'),
    sub('Tanda kekurangan unsur hara'),
    poin([
      'Daun tua menguning merata, tanaman kerdil: sering karena kurang N.',
      'Daun keunguan, tanaman lambat tumbuh: bisa karena kurang P.',
      'Tepi daun tua cokelat seperti terbakar: bisa karena kurang K.',
      'Ujung buah tomat/cabai hitam dan busuk: kurang kalsium atau siraman tidak teratur.',
    ]),
    tips('Gejala daun menguning juga bisa karena terlalu banyak air atau kurang cahaya. Periksa penyiraman dan cahaya dulu sebelum menambah pupuk.'),
    tips('Hitung takaran pupuk sesuai label dan jumlah air di menu Alat.'),
  ],
);

final pKompos = Panduan(
  id: 'kompos',
  judul: 'Membuat Kompos Rumahan',
  ringkas: 'Mengolah sisa dapur dan daun kering menjadi pupuk gratis.',
  ikon: Icons.recycling,
  warna: _teal,
  menitBaca: 4,
  isi: [
    p('Kompos bisa dibuat dari sampah dapur dan daun kering. Selain menghemat biaya pupuk, sampah rumah tangga juga berkurang.'),
    sub('Bahan'),
    poin([
      'Bahan hijau (basah): sisa sayur, kulit buah, ampas kopi/teh, rumput segar.',
      'Bahan cokelat (kering): daun kering, ranting kecil, serbuk gergaji, kardus/kertas tanpa tinta warna yang dicabik.',
      'Wadah: ember atau tong bekas yang diberi lubang udara, keranjang takakura, atau lubang di tanah.',
    ]),
    awas('Jangan memasukkan daging, tulang, ikan, susu, minyak, atau kotoran hewan peliharaan. Bahan ini menimbulkan bau dan mengundang lalat serta tikus.'),
    sub('Cara membuat'),
    langkah([
      'Cacah bahan menjadi kecil-kecil agar cepat terurai.',
      'Susun berlapis: bahan cokelat di dasar, lalu bahan hijau, lalu cokelat lagi. Perbandingan kira-kira 2 bagian cokelat : 1 bagian hijau.',
      'Tambahkan segenggam tanah atau kompos jadi sebagai "biang". Bisa juga disiram larutan EM4 sesuai label.',
      'Jaga kelembapan seperti spons yang diperas: basah tapi tidak menetes.',
      'Aduk seminggu sekali agar mendapat udara.',
      'Kompos matang dalam 1–3 bulan.',
    ]),
    sub('Ciri kompos sudah matang'),
    poin([
      'Warna cokelat kehitaman, gembur seperti tanah.',
      'Berbau tanah, tidak berbau busuk.',
      'Bentuk bahan asal sudah tidak terlihat lagi.',
      'Suhunya sudah tidak hangat.',
    ]),
    sub('Masalah yang sering muncul'),
    poin([
      'Bau busuk: terlalu basah atau terlalu banyak bahan hijau. Tambahkan bahan cokelat dan aduk.',
      'Tidak terurai: terlalu kering. Percikkan air.',
      'Banyak belatung lalat: tutup permukaan dengan bahan cokelat atau tanah.',
    ]),
  ],
);

final pSiram = Panduan(
  id: 'siram',
  judul: 'Menyiram dengan Benar',
  ringkas: 'Kapan menyiram, berapa banyak, dan tanda kelebihan atau kekurangan air.',
  ikon: Icons.water_drop_outlined,
  warna: _biru,
  menitBaca: 3,
  isi: [
    p('Kesalahan yang paling sering dialami pemula justru menyiram terlalu banyak. Akar juga butuh udara. Media yang selalu becek membuat akar busuk.'),
    sub('Kapan menyiram'),
    poin([
      'Waktu terbaik: pagi hari (sebelum jam 9) dan/atau sore hari (setelah jam 3).',
      'Uji jari: tusukkan jari ke media sedalam 2–3 cm. Bila terasa kering, siram. Bila masih lembap, tunda.',
      'Musim kemarau: biasanya 1–2 kali sehari. Musim hujan: bisa tidak perlu menyiram sama sekali.',
      'Pot kecil dan pot tanah liat lebih cepat kering daripada pot besar.',
    ]),
    sub('Cara menyiram'),
    poin([
      'Siram ke media di sekitar pangkal tanaman, bukan ke daun.',
      'Siram sampai air sedikit keluar dari lubang di bawah wadah, artinya seluruh media sudah basah.',
      'Pakai gembor atau tutup botol berlubang agar aliran air halus dan media tidak terkikis.',
    ]),
    sub('Tanda kekurangan dan kelebihan air'),
    poin([
      'Kurang air: daun layu di siang hari dan tidak segar kembali di sore hari, media kering dan menjauh dari tepi pot.',
      'Kelebihan air: daun bawah menguning, tanaman layu padahal media basah, media berbau asam, muncul lumut.',
    ]),
    tips('Mulsa (jerami, daun kering, atau sekam) di atas permukaan media membantu menahan kelembapan saat kemarau.'),
    awas('Daun yang sedikit layu di siang terik lalu segar kembali di sore hari itu normal, bukan tanda harus disiram.'),
  ],
);

final pHama = Panduan(
  id: 'hama',
  judul: 'Mengenali & Mengatasi Hama',
  ringkas: 'Hama dan penyakit yang umum, serta cara mengendalikannya dengan ramah.',
  ikon: Icons.bug_report_outlined,
  warna: _merah,
  menitBaca: 6,
  isi: [
    p('Kebun rumahan hampir pasti didatangi hama. Tujuannya bukan memusnahkan semua serangga, tetapi menjaga agar kerusakan tetap kecil. Tanaman yang sehat (cukup cahaya, air, dan hara) jauh lebih tahan serangan.'),
    sub('Kebiasaan pencegahan'),
    poin([
      'Periksa tanaman 2–3 kali seminggu, terutama balik daun dan pucuk.',
      'Buang daun yang sakit atau busuk dan buah yang jatuh.',
      'Beri jarak antartanaman agar udara mengalir.',
      'Jangan menanam jenis yang sama (misalnya cabai, tomat, terong) di media yang sama berkali-kali.',
      'Tanam bunga atau herbal beraroma (kemangi, serai, bunga tahi kotok/marigold) di sekitar kebun.',
    ]),
    sub('Hama yang sering muncul'),
    poin([
      'Kutu daun: serangga kecil hijau/hitam bergerombol di pucuk. Semprot air atau air sabun encer.',
      'Kutu kebul: serangga putih kecil yang beterbangan bila daun digoyang. Pasang perangkap lem kuning.',
      'Thrips dan tungau: daun keriting, berbintik keperakan atau kuning. Semprot air ke balik daun.',
      'Ulat: daun berlubang dan ada kotoran hitam kecil. Ambil manual pagi atau sore hari.',
      'Siput dan bekicot: daun bolong dan ada jejak lendir. Ambil malam hari, pasang perangkap kulit jeruk.',
      'Lalat buah: buah berlubang dan busuk. Buang buah yang terserang, bisa dibungkus atau pasang perangkap.',
    ]),
    sub('Penyakit yang sering muncul'),
    poin([
      'Rebah semai: batang bibit busuk di pangkal lalu roboh. Kurangi siraman, pakai media semai yang bersih.',
      'Bercak daun dan busuk: biasanya karena terlalu lembap. Buang daun sakit, hindari menyiram daun di sore hari.',
      'Embun tepung: lapisan putih seperti bedak di daun. Buang daun yang terserang, perbaiki sirkulasi udara.',
      'Layu: tanaman layu mendadak meski media basah. Cabut tanaman sakit, jangan pakai media itu untuk tanaman sejenis.',
      'Virus (daun keriting, belang kuning-hijau, kerdil): tidak bisa diobati. Cabut dan musnahkan agar tidak menular.',
    ]),
    sub('Cara pengendalian ramah'),
    langkah([
      'Manual dulu: ambil hama dengan tangan, potong bagian yang terserang.',
      'Semprot air bersih yang agak kencang untuk merontokkan kutu.',
      'Air sabun encer: sekitar 1 sendok teh sabun cair tanpa pewangi dalam 1 liter air. Coba dulu pada beberapa daun dan tunggu sehari.',
      'Pestisida nabati, misalnya rendaman bawang putih atau daun pepaya yang disaring dan diencerkan. Semprot sore hari.',
      'Perangkap: lem kuning untuk kutu kebul, perangkap botol untuk lalat buah.',
      'Bila serangan parah, boleh memakai pestisida dari toko pertanian.',
    ]),
    awas('Pestisida (termasuk yang nabati) tetap bisa mengiritasi kulit dan mata. Pakai sarung tangan, jauhkan dari anak-anak, dan cuci hasil panen sebelum dimakan. Bila memakai pestisida kimia, wajib mengikuti dosis di label dan memperhatikan masa tunggu sebelum panen.'),
    tips('Tidak yakin masalahnya apa? Buka "Tanaman bermasalah?" di Beranda atau Panduan, lalu cari dari gejala yang terlihat.'),
    tips('Catat setiap serangan hama di menu Kebunku. Lama-lama Anda akan tahu hama apa yang sering datang di musim tertentu.'),
  ],
);

final pPanen = Panduan(
  id: 'panen',
  judul: 'Panen & Menyimpan Hasil',
  ringkas: 'Waktu dan cara memanen agar hasil segar dan tanaman terus berproduksi.',
  ikon: Icons.shopping_basket_outlined,
  warna: _oranye,
  menitBaca: 3,
  isi: [
    p('Panen di waktu yang tepat membuat sayur lebih enak dan tanaman berbuah lebih lama.'),
    sub('Waktu panen'),
    poin([
      'Pagi hari, setelah embun mengering, adalah waktu terbaik. Sayur masih segar dan renyah.',
      'Hindari panen di siang terik karena sayur cepat layu.',
      'Perkiraan tanggal panen ada di menu Kebunku. Namun yang paling menentukan adalah ciri fisik tanaman, lihat bagian "Tanda siap panen" pada setiap tanaman.',
    ]),
    sub('Cara panen'),
    poin([
      'Sayur cabut (bayam, sawi, pakcoy): cabut seluruh tanaman atau potong di pangkal.',
      'Sayur potong (kangkung, daun bawang, seledri): potong dan sisakan pangkal agar tumbuh lagi.',
      'Sayur buah (cabai, tomat, terong, timun): petik buah dengan tangkainya memakai gunting bersih agar batang tidak sobek.',
      'Petik rutin. Buah yang dibiarkan terlalu tua di batang membuat tanaman berhenti berbunga.',
    ]),
    sub('Menyimpan hasil panen'),
    poin([
      'Sayur daun: jangan dicuci sebelum disimpan. Bungkus kertas/koran lalu simpan di kulkas.',
      'Cabai: buang tangkai yang busuk, simpan di wadah kering di kulkas.',
      'Tomat: yang belum matang biarkan di suhu ruang sampai merah.',
      'Bawang merah, jahe, kunyit: angin-anginkan sampai kering, simpan di tempat sejuk.',
    ]),
    tips('Catat berat hasil panen di menu Kebunku untuk melihat total hasil kebun Anda.'),
  ],
);

final pHidroponik = Panduan(
  id: 'hidroponik',
  judul: 'Hidroponik Sederhana (Sistem Sumbu)',
  ringkas: 'Menanam sayur daun tanpa tanah dengan alat sederhana.',
  ikon: Icons.opacity,
  warna: _biru,
  menitBaca: 5,
  isi: [
    p('Hidroponik adalah menanam tanpa tanah, memakai air yang diberi nutrisi. Sistem sumbu (wick) paling sederhana karena tidak butuh pompa atau listrik. Cocok untuk sayur daun seperti pakcoy, sawi, selada, dan kangkung.'),
    sub('Alat dan bahan'),
    poin([
      'Botol plastik bekas 1,5 liter (atau kotak styrofoam/kontainer untuk banyak tanaman).',
      'Sumbu dari kain flanel.',
      'Netpot (pot kecil berlubang) atau gelas plastik yang dilubangi.',
      'Rockwool atau media lain untuk semai.',
      'Nutrisi hidroponik (umumnya AB mix: larutan A dan B).',
      'Disarankan: alat ukur TDS/PPM untuk mengukur kepekatan nutrisi.',
    ]),
    sub('Langkah-langkah'),
    langkah([
      'Semai benih di potongan rockwool yang dibasahi. Simpan di tempat gelap 1–2 hari sampai berkecambah, lalu pindahkan ke tempat terang.',
      'Potong botol menjadi dua. Bagian atas dibalik sebagai tempat tanaman, bagian bawah sebagai bak air.',
      'Pasang sumbu flanel melalui netpot sampai menjuntai ke bak air.',
      'Saat bibit punya 2–4 daun sejati (±2 minggu), pindahkan rockwool ke netpot.',
      'Isi bak dengan air yang sudah dicampur nutrisi AB mix sesuai petunjuk kemasan.',
      'Tutup bak agar tidak kena cahaya langsung (cegah lumut), misalnya dibungkus plastik hitam atau dicat.',
      'Tambahkan larutan nutrisi bila berkurang. Ganti seluruh larutan sekitar 1–2 minggu sekali.',
    ]),
    awas('Larutan A dan B jangan dicampur dalam keadaan pekat. Masing-masing dilarutkan ke air terlebih dahulu sesuai petunjuk kemasan.'),
    tips('Kepekatan nutrisi untuk sayur daun umumnya berada di kisaran beberapa ratus sampai sekitar seribu PPM, tergantung jenis dan umur tanaman. Ikuti rekomendasi produsen nutrisi yang Anda pakai.'),
  ],
);

final pKesalahan = Panduan(
  id: 'kesalahan',
  judul: '10 Kesalahan Umum Pemula',
  ringkas: 'Hal-hal yang sering membuat tanaman gagal, dan cara menghindarinya.',
  ikon: Icons.lightbulb_outline,
  warna: _ungu,
  menitBaca: 3,
  isi: [
    langkah([
      'Lokasi kurang cahaya. Tanaman kurus memanjang dan tidak berbuah. Pindahkan ke tempat yang lebih terang.',
      'Menyiram terlalu sering. Gunakan uji jari sebelum menyiram.',
      'Wadah tanpa lubang pembuangan. Akar busuk karena air tergenang.',
      'Memakai pupuk kandang mentah. Akar terbakar. Pakai yang sudah matang.',
      'Memupuk terlalu banyak sekaligus. Ingat: sedikit tapi rutin.',
      'Menanam terlalu rapat. Tanaman berebut cahaya dan mudah sakit. Jarangkan bibit.',
      'Wadah terlalu kecil untuk sayur buah. Cabai dan tomat butuh polybag minimal 35×35 cm.',
      'Terlambat mengatasi hama. Periksa balik daun secara rutin.',
      'Menanam jenis yang tidak cocok dengan iklim setempat. Pilih varietas yang sesuai dataran Anda.',
      'Menanam terlalu banyak di awal. Mulai dari sedikit, lalu tambah setelah berhasil.',
    ]),
    tips('Gagal itu wajar dan bagian dari belajar. Catat apa yang terjadi, lalu coba lagi dengan perbaikan.'),
  ],
);

final pMusim = Panduan(
  id: 'musim',
  judul: 'Menanam di Musim Hujan & Kemarau',
  ringkas: 'Penyesuaian perawatan dan pilihan tanaman mengikuti musim.',
  ikon: Icons.cloud_outlined,
  warna: _teal,
  menitBaca: 3,
  isi: [
    p('Di Indonesia, musim kemarau dan musim hujan sangat memengaruhi kebun. Waktunya berbeda-beda di tiap daerah, jadi perhatikan cuaca di tempat Anda.'),
    sub('Musim kemarau'),
    poin([
      'Cocok untuk cabai, tomat, bawang merah, dan sayur buah lainnya karena penyakit jamur lebih jarang.',
      'Siram lebih sering dan pakai mulsa untuk menahan kelembapan.',
      'Hama seperti thrips, tungau, dan kutu kebul biasanya lebih banyak. Periksa balik daun lebih sering.',
    ]),
    sub('Musim hujan'),
    poin([
      'Cocok untuk sayur daun seperti kangkung, bayam, dan sawi, serta jahe dan kunyit.',
      'Pastikan wadah tidak tergenang. Naikkan polybag di atas batu bata atau rak.',
      'Penyakit jamur dan busuk lebih mudah muncul. Beri jarak antartanaman dan buang daun yang sakit.',
      'Pupuk mudah tercuci air hujan. Lebih baik pupuk sedikit tapi lebih sering.',
      'Atap plastik bening sederhana bisa melindungi tanaman dari hujan deras.',
    ]),
    tips('Tanyakan kepada petani atau penyuluh di sekitar Anda tentang waktu tanam yang biasa dipakai di daerah Anda.'),
  ],
);

final semuaKelompok = [
  KelompokPanduan('Untuk pemula', [pMulai, pKesalahan]),
  KelompokPanduan('Persiapan', [pLokasi, pWadah, pMedia]),
  KelompokPanduan('Benih & menanam', [pBenih, pSemai]),
  KelompokPanduan('Perawatan', [pPupuk, pKompos, pSiram, pHama, pMusim]),
  KelompokPanduan('Panen & lainnya', [pPanen, pHidroponik]),
];

List<Panduan> get semuaPanduan => [for (final k in semuaKelompok) ...k.daftar];

Panduan? panduanById(String id) {
  for (final p in semuaPanduan) {
    if (p.id == id) return p;
  }
  return null;
}

/// Tips singkat yang tampil bergantian di beranda.
const tipsHarian = [
  'Uji jari sebelum menyiram: bila media 2–3 cm di bawah permukaan masih lembap, tunda penyiraman.',
  'Pupuk sedikit tapi rutin lebih aman daripada banyak sekaligus.',
  'Periksa balik daun 2–3 kali seminggu. Hama lebih mudah diatasi bila ketahuan sejak awal.',
  'Panen sayur di pagi hari agar lebih segar dan renyah.',
  'Pupuk kandang yang dipakai harus sudah matang: gelap, gembur, dan tidak berbau menyengat.',
  'Tanam sayur daun bergilir setiap 1–2 minggu agar panen tidak putus.',
  'Pindah tanam sebaiknya sore hari supaya bibit tidak langsung kepanasan.',
  'Buang daun yang sakit dan buah yang jatuh untuk mencegah penyakit menyebar.',
  'Sisa sayur dan daun kering bisa diolah menjadi kompos gratis.',
  'Polybag diberi alas batu bata saat musim hujan agar air tidak menggenang.',
];
