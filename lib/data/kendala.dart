import 'package:flutter/material.dart';

// Kendala (masalah) yang sering muncul di kebun rumahan: penyakit, hama,
// kekurangan hara, dan masalah lingkungan. Dicari dari gejala yang terlihat.
//
// `id` dipakai sebagai kunci; jangan diganti setelah rilis.
// `tanaman` berisi id dari data/tanaman.dart; kosong berarti bisa menyerang banyak tanaman.

enum JenisKendala { jamur, bakteri, virus, hama, hara, lingkungan }

extension JenisKendalaInfo on JenisKendala {
  String get teks => switch (this) {
        JenisKendala.jamur => 'Penyakit jamur',
        JenisKendala.bakteri => 'Penyakit bakteri',
        JenisKendala.virus => 'Penyakit virus',
        JenisKendala.hama => 'Hama',
        JenisKendala.hara => 'Kekurangan/kelebihan hara',
        JenisKendala.lingkungan => 'Cuaca & perawatan',
      };

  String get pendek => switch (this) {
        JenisKendala.jamur => 'Jamur',
        JenisKendala.bakteri => 'Bakteri',
        JenisKendala.virus => 'Virus',
        JenisKendala.hama => 'Hama',
        JenisKendala.hara => 'Hara',
        JenisKendala.lingkungan => 'Perawatan',
      };

  IconData get ikon => switch (this) {
        JenisKendala.jamur => Icons.coronavirus_outlined,
        JenisKendala.bakteri => Icons.water_drop_outlined,
        JenisKendala.virus => Icons.blur_on,
        JenisKendala.hama => Icons.bug_report_outlined,
        JenisKendala.hara => Icons.science_outlined,
        JenisKendala.lingkungan => Icons.wb_sunny_outlined,
      };

  Color get warna => switch (this) {
        JenisKendala.jamur => const Color(0xFF6D4C41),
        JenisKendala.bakteri => const Color(0xFF00838F),
        JenisKendala.virus => const Color(0xFF8E24AA),
        JenisKendala.hama => const Color(0xFFC62828),
        JenisKendala.hara => const Color(0xFFEF6C00),
        JenisKendala.lingkungan => const Color(0xFF1565C0),
      };
}

enum BagianTanaman { daun, batang, buah, akar, bibit, seluruh }

extension BagianTanamanInfo on BagianTanaman {
  String get teks => switch (this) {
        BagianTanaman.daun => 'Daun',
        BagianTanaman.batang => 'Batang & pangkal',
        BagianTanaman.buah => 'Bunga & buah',
        BagianTanaman.akar => 'Akar & umbi',
        BagianTanaman.bibit => 'Bibit / semaian',
        BagianTanaman.seluruh => 'Seluruh tanaman',
      };
}

class Kendala {
  final String id;
  final String nama;
  final JenisKendala jenis;
  final List<BagianTanaman> bagian;
  final String ringkas;
  final List<String> gejala;
  final String penyebab;
  final List<String> tanaman;
  final List<String> penanganan;
  final List<String> pencegahan;
  final String? awas;

  const Kendala({
    required this.id,
    required this.nama,
    required this.jenis,
    required this.bagian,
    required this.ringkas,
    required this.gejala,
    required this.penyebab,
    this.tanaman = const [],
    required this.penanganan,
    required this.pencegahan,
    this.awas,
  });

  bool menyerang(String tanamanId) => tanaman.isEmpty || tanaman.contains(tanamanId);
}

const disclaimerKendala =
    'Gejala beberapa masalah bisa mirip satu sama lain, jadi hasil pencarian ini adalah dugaan. '
    'Cara mengatasi di sini adalah salah satu metode; masih banyak cara lain yang dipakai orang. '
    'Bila serangan luas atau ragu, tanyakan ke penyuluh pertanian setempat atau toko pertanian.';

const _cabai = ['cabai_rawit', 'cabai_besar'];
const _terongTerongan = ['cabai_rawit', 'cabai_besar', 'tomat', 'terong'];
const _sawiSawian = ['sawi', 'pakcoy', 'selada'];

const _tanganiPestisida =
    'Bila serangan berat, boleh memakai pestisida dari toko pertanian yang sesuai untuk hama/penyakit ini. '
    'Ikuti dosis dan masa tunggu panen yang tertulis di label.';

const daftarKendala = <Kendala>[
  // ------------------------------------------------------------ JAMUR
  Kendala(
    id: 'rebah_semai',
    nama: 'Rebah semai',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.bibit, BagianTanaman.batang],
    ringkas: 'Bibit muda tiba-tiba roboh karena pangkal batangnya busuk.',
    gejala: [
      'Pangkal batang bibit mengecil, kecokelatan, dan tampak basah.',
      'Bibit rebah satu per satu, lalu layu dan mati.',
      'Sering terjadi di persemaian yang lembap dan rapat.',
    ],
    penyebab: 'Jamur tanah (misalnya Pythium dan Rhizoctonia) yang berkembang di media semai yang terlalu basah dan kurang udara.',
    penanganan: [
      'Buang bibit yang rebah beserta media di sekitarnya.',
      'Kurangi penyiraman, biarkan permukaan media sedikit mengering.',
      'Letakkan semaian di tempat yang lebih terang dan berangin.',
      'Bila menyebar, pindahkan bibit sehat ke media baru.',
    ],
    pencegahan: [
      'Pakai media semai yang bersih dan gembur (misalnya cocopeat atau kompos halus yang sudah dijemur).',
      'Jangan menabur benih terlalu rapat.',
      'Siram dengan semprotan halus secukupnya, jangan sampai becek.',
    ],
  ),
  Kendala(
    id: 'bercak_daun',
    nama: 'Bercak daun',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.daun],
    ringkas: 'Bercak cokelat atau kehitaman di daun, kadang bercincin seperti mata.',
    gejala: [
      'Bercak bulat cokelat, kadang bagian tengahnya pucat atau bercincin.',
      'Biasanya mulai dari daun bawah lalu naik ke atas.',
      'Daun yang parah menguning lalu rontok.',
    ],
    penyebab: 'Jamur (misalnya Cercospora atau Alternaria) yang menyebar lewat percikan air, terutama saat musim hujan dan tanaman rapat.',
    tanaman: [..._terongTerongan, 'sawi', 'pakcoy', 'seledri', 'okra'],
    penanganan: [
      'Petik dan buang daun yang berbercak, jangan dijadikan kompos.',
      'Siram di pangkal tanaman, bukan ke daun.',
      'Beri jarak antartanaman agar daun cepat kering.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Buang daun bawah yang menyentuh tanah.',
      'Pakai mulsa agar percikan tanah tidak mengenai daun.',
      'Hindari menyiram daun di sore hari.',
    ],
  ),
  Kendala(
    id: 'embun_tepung',
    nama: 'Embun tepung',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.daun],
    ringkas: 'Lapisan putih seperti bedak atau tepung di permukaan daun.',
    gejala: [
      'Bercak putih seperti tepung, mudah diusap dengan jari.',
      'Lama-lama menutupi daun, daun menguning dan mengering.',
      'Sering muncul saat udara lembap tetapi jarang hujan.',
    ],
    penyebab: 'Jamur embun tepung yang menyebar lewat udara, didukung kelembapan tinggi dan sirkulasi udara yang buruk.',
    tanaman: ['timun', 'cabai_rawit', 'cabai_besar', 'tomat', 'okra', 'kacang_panjang'],
    penanganan: [
      'Buang daun yang tertutup lapisan putih.',
      'Perbaiki sirkulasi udara: pangkas daun yang terlalu rimbun.',
      'Sebagian pekebun menyemprot larutan baking soda atau susu encer; coba dulu di beberapa daun.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Tanam di tempat yang cukup cahaya dan berangin.',
      'Jangan menanam terlalu rapat.',
    ],
  ),
  Kendala(
    id: 'antraknosa',
    nama: 'Antraknosa (patek)',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.buah],
    ringkas: 'Bercak hitam cekung di buah, lalu buah busuk dan rontok.',
    gejala: [
      'Bercak cokelat kehitaman yang cekung di buah, sering bercincin.',
      'Buah mengerut, busuk, dan rontok.',
      'Paling sering di cabai saat musim hujan.',
    ],
    penyebab: 'Jamur Colletotrichum yang menyebar lewat percikan air hujan dan buah sakit yang dibiarkan.',
    tanaman: [..._cabai, 'tomat', 'timun'],
    penanganan: [
      'Petik semua buah yang terserang dan buang jauh dari kebun (jangan dikompos).',
      'Pungut buah yang jatuh.',
      'Kurangi kelembapan: pangkas daun yang rimbun, jangan siram dari atas.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Pakai benih dari buah yang sehat.',
      'Rajin panen, jangan biarkan buah terlalu lama matang di pohon saat musim hujan.',
      'Beri atap plastik sederhana saat hujan terus-menerus.',
    ],
  ),
  Kendala(
    id: 'hawar_daun',
    nama: 'Hawar daun (busuk daun)',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.daun, BagianTanaman.batang],
    ringkas: 'Bercak basah cokelat kehitaman yang meluas cepat di daun dan batang.',
    gejala: [
      'Bercak besar kehijauan basah, lalu cokelat kehitaman.',
      'Di balik daun kadang ada lapisan putih saat pagi yang lembap.',
      'Menyebar sangat cepat saat cuaca dingin dan basah, tanaman bisa mati dalam beberapa hari.',
    ],
    penyebab: 'Organisme mirip jamur (Phytophthora) yang menyukai cuaca lembap dan dingin.',
    tanaman: ['tomat', ..._cabai],
    penanganan: [
      'Segera buang daun dan batang yang terserang.',
      'Bila sebagian besar tanaman sudah terserang, cabut dan musnahkan.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Lindungi tanaman dari hujan terus-menerus dengan atap plastik.',
      'Jaga jarak tanam dan buang daun bawah.',
      'Jangan menanam tomat di bekas tanaman yang sakit.',
    ],
  ),
  Kendala(
    id: 'layu_fusarium',
    nama: 'Layu fusarium',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.seluruh, BagianTanaman.daun],
    ringkas: 'Daun bawah menguning dan layu perlahan, sering hanya di satu sisi.',
    gejala: [
      'Daun bawah menguning, layu, lalu naik ke atas.',
      'Kadang hanya satu sisi tanaman yang layu.',
      'Bila batang bawah dibelah, jaringan di dalamnya berwarna cokelat.',
      'Tanaman layu perlahan dalam beberapa hari sampai minggu.',
    ],
    penyebab: 'Jamur tanah Fusarium yang masuk lewat akar dan menyumbat pembuluh. Bertahan lama di media/tanah.',
    tanaman: [..._terongTerongan, 'bawang_merah'],
    penanganan: [
      'Cabut tanaman yang layu beserta akarnya, musnahkan.',
      'Jangan memakai lagi media dari polybag itu untuk tanaman sejenis.',
      'Media bekas bisa dijemur beberapa minggu sebelum dipakai untuk tanaman lain.',
    ],
    pencegahan: [
      'Pakai media baru atau media yang sudah dijemur.',
      'Gilir tanaman: jangan menanam cabai/tomat/terong di media yang sama berulang kali.',
      'Tambahkan kompos matang; sebagian pekebun memakai agen hayati seperti Trichoderma sesuai petunjuk kemasan.',
    ],
  ),
  Kendala(
    id: 'karat_putih',
    nama: 'Karat putih',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.daun],
    ringkas: 'Bintil putih di balik daun, bagian atasnya berbercak kuning.',
    gejala: [
      'Bintil putih menonjol di permukaan bawah daun.',
      'Permukaan atas daun berbercak kuning pucat.',
      'Daun bisa berubah bentuk dan menebal.',
    ],
    penyebab: 'Organisme mirip jamur (Albugo) yang berkembang saat lembap.',
    tanaman: ['kangkung', 'bayam', 'sawi', 'pakcoy'],
    penanganan: [
      'Petik daun yang terserang. Sayur yang bintilnya sedikit masih bisa dikonsumsi setelah bagian sakit dibuang.',
      'Kurangi kelembapan, beri jarak antartanaman.',
    ],
    pencegahan: [
      'Jangan menanam terlalu rapat.',
      'Siram pagi hari agar daun cepat kering.',
    ],
  ),
  Kendala(
    id: 'bercak_ungu',
    nama: 'Bercak ungu bawang (trotol)',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.daun],
    ringkas: 'Bercak lonjong keunguan di daun bawang, ujung daun mengering.',
    gejala: [
      'Bercak kecil putih yang membesar menjadi lonjong keunguan dengan tepi kuning.',
      'Ujung daun mengering dan patah.',
      'Umbi menjadi kecil bila serangan berat.',
    ],
    penyebab: 'Jamur Alternaria porri, berkembang di musim hujan.',
    tanaman: ['bawang_merah', 'daun_bawang'],
    penanganan: [
      'Potong dan buang daun yang terserang.',
      'Kurangi penyiraman saat cuaca lembap.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Tanam bawang merah di musim kemarau bila memungkinkan.',
      'Pakai umbi bibit yang sehat.',
      'Pastikan media tidak becek.',
    ],
  ),
  Kendala(
    id: 'busuk_rimpang',
    nama: 'Busuk rimpang',
    jenis: JenisKendala.jamur,
    bagian: [BagianTanaman.akar, BagianTanaman.daun],
    ringkas: 'Rimpang jahe/kunyit lunak dan berbau busuk, daun menguning.',
    gejala: [
      'Daun menguning dari bawah, batang semu mudah dicabut.',
      'Rimpang lunak, kebasahan, dan berbau busuk.',
    ],
    penyebab: 'Jamur atau bakteri tanah yang berkembang di media yang tergenang.',
    tanaman: ['jahe', 'kunyit'],
    penanganan: [
      'Bongkar dan buang rimpang yang busuk.',
      'Jangan memakai media itu lagi untuk jahe/kunyit.',
    ],
    pencegahan: [
      'Pakai rimpang bibit yang sehat dan keras.',
      'Pastikan polybag/karung berlubang banyak dan tidak tergenang.',
      'Jangan menyiram berlebihan, terutama di musim hujan.',
    ],
  ),
  // ------------------------------------------------------------ BAKTERI
  Kendala(
    id: 'layu_bakteri',
    nama: 'Layu bakteri',
    jenis: JenisKendala.bakteri,
    bagian: [BagianTanaman.seluruh],
    ringkas: 'Tanaman layu mendadak padahal daun masih hijau dan media basah.',
    gejala: [
      'Tanaman layu di siang hari, awalnya segar lagi di sore hari, lalu layu permanen.',
      'Daun tetap hijau saat layu (tidak menguning dulu).',
      'Uji sederhana: potong batang bawah, celupkan ke segelas air jernih. Bila keluar cairan putih seperti asap, kemungkinan besar layu bakteri.',
    ],
    penyebab: 'Bakteri tanah (Ralstonia) yang menyumbat pembuluh. Menular lewat tanah, air, dan alat.',
    tanaman: [..._terongTerongan, 'jahe'],
    penanganan: [
      'Cabut tanaman yang layu beserta akarnya dan musnahkan. Tidak ada obat yang menyembuhkan.',
      'Buang media dari polybag tersebut, jangan dipakai untuk tanaman sejenis.',
      'Cuci gunting atau alat yang dipakai.',
    ],
    pencegahan: [
      'Pakai media baru atau yang sudah dijemur lama.',
      'Gilir jenis tanaman.',
      'Pastikan drainase baik; bakteri ini menyukai media becek dan panas.',
    ],
  ),
  Kendala(
    id: 'busuk_lunak',
    nama: 'Busuk lunak',
    jenis: JenisKendala.bakteri,
    bagian: [BagianTanaman.batang, BagianTanaman.daun],
    ringkas: 'Pangkal atau daun sayur berlendir, lembek, dan berbau busuk.',
    gejala: [
      'Bagian pangkal atau daun berair, lembek, dan berlendir.',
      'Berbau busuk menyengat.',
      'Sering saat musim hujan atau media terlalu basah.',
    ],
    penyebab: 'Bakteri (Erwinia/Pectobacterium) yang masuk lewat luka dan berkembang di kondisi basah.',
    tanaman: _sawiSawian,
    penanganan: [
      'Cabut dan buang tanaman yang busuk.',
      'Kurangi penyiraman dan perbaiki drainase.',
    ],
    pencegahan: [
      'Jangan menyiram berlebihan, beri jarak tanam.',
      'Hindari melukai tanaman saat merawat.',
      'Naikkan polybag di atas alas saat musim hujan.',
    ],
  ),
  // ------------------------------------------------------------ VIRUS
  Kendala(
    id: 'virus_kuning',
    nama: 'Virus kuning (bule)',
    jenis: JenisKendala.virus,
    bagian: [BagianTanaman.daun, BagianTanaman.seluruh],
    ringkas: 'Daun muda kuning cerah, keriting, mengecil; tanaman kerdil.',
    gejala: [
      'Daun pucuk menguning terang atau belang kuning.',
      'Daun keriting, cekung seperti mangkuk, dan mengecil.',
      'Tanaman kerdil dan bunga/buah sedikit.',
      'Biasanya banyak kutu kebul (serangga putih kecil) di sekitarnya.',
    ],
    penyebab: 'Virus (Begomovirus/Gemini) yang ditularkan kutu kebul.',
    tanaman: [..._cabai, 'tomat'],
    penanganan: [
      'Cabut tanaman yang terserang dan masukkan ke kantong plastik sebelum dibuang, agar kutu tidak berpindah.',
      'Tidak ada obat untuk virus. Fokus mengendalikan kutu kebul (lihat "Kutu kebul").',
    ],
    pencegahan: [
      'Pasang perangkap lem kuning sejak awal tanam.',
      'Pakai bibit sehat dan bersih dari kutu.',
      'Bila memungkinkan, semai di dalam sungkup kain kasa.',
    ],
    awas: 'Tanaman yang sudah terkena virus tidak bisa sembuh. Semakin lama dibiarkan, semakin banyak tanaman lain yang tertular.',
  ),
  Kendala(
    id: 'virus_mosaik',
    nama: 'Virus mosaik',
    jenis: JenisKendala.virus,
    bagian: [BagianTanaman.daun, BagianTanaman.buah],
    ringkas: 'Daun belang hijau tua dan hijau muda seperti mosaik.',
    gejala: [
      'Daun belang-belang hijau tua dan hijau muda/kuning.',
      'Daun berkerut atau berubah bentuk, tanaman kurang tumbuh.',
      'Buah bisa berbintil atau belang.',
    ],
    penyebab: 'Berbagai virus mosaik yang ditularkan kutu daun, tangan, atau alat yang tercemar.',
    tanaman: [..._cabai, 'tomat', 'timun', 'kacang_panjang'],
    penanganan: [
      'Cabut dan musnahkan tanaman yang terserang.',
      'Cuci tangan dan alat setelah memegang tanaman sakit.',
      'Kendalikan kutu daun.',
    ],
    pencegahan: [
      'Pakai benih dan bibit dari sumber yang baik.',
      'Kendalikan kutu daun sejak awal.',
    ],
    awas: 'Tidak ada obat untuk virus tanaman. Cabut tanaman sakit secepatnya.',
  ),
  // ------------------------------------------------------------ HAMA
  Kendala(
    id: 'kutu_daun',
    nama: 'Kutu daun (aphid)',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun, BagianTanaman.bibit],
    ringkas: 'Serangga kecil hijau/hitam bergerombol di pucuk dan balik daun.',
    gejala: [
      'Gerombolan serangga kecil hijau, hitam, atau kuning di pucuk dan balik daun.',
      'Daun muda keriting dan lengket.',
      'Banyak semut naik-turun tanaman (semut menyukai cairan manis dari kutu).',
      'Kadang muncul lapisan hitam seperti jelaga di daun.',
    ],
    penyebab: 'Kutu daun mengisap cairan tanaman dan bisa menularkan virus. Cepat berkembang saat cuaca kering.',
    penanganan: [
      'Semprot air bersih yang agak kencang ke bagian yang terserang.',
      'Semprot air sabun encer (±1 sendok teh sabun cair tanpa pewangi per liter air); coba dulu di beberapa daun.',
      'Potong pucuk yang penuh kutu.',
      'Kendalikan semut yang "menggembalakan" kutu.',
    ],
    pencegahan: [
      'Periksa pucuk dan balik daun 2–3 kali seminggu.',
      'Jangan memupuk N berlebihan (pucuk yang terlalu subur disukai kutu).',
      'Biarkan kumbang koksi (kepik) yang memakan kutu.',
    ],
  ),
  Kendala(
    id: 'kutu_kebul',
    nama: 'Kutu kebul',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun],
    ringkas: 'Serangga putih kecil beterbangan saat daun digoyang.',
    gejala: [
      'Serangga putih kecil seperti debu beterbangan saat tanaman disentuh.',
      'Banyak di balik daun, beserta telur dan nimfa pipih.',
      'Daun menguning dan lengket.',
    ],
    penyebab: 'Kutu kebul mengisap cairan daun dan menularkan virus kuning.',
    tanaman: [..._cabai, 'tomat', 'terong', 'okra', 'timun'],
    penanganan: [
      'Pasang perangkap lem kuning di dekat tanaman.',
      'Semprot air sabun encer ke balik daun, ulangi setiap 3–4 hari.',
      'Buang daun bawah yang penuh telur dan nimfa.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Pasang perangkap lem kuning sejak awal tanam.',
      'Jangan meletakkan tanaman sehat dekat tanaman yang penuh kutu kebul.',
    ],
  ),
  Kendala(
    id: 'thrips',
    nama: 'Thrips',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun, BagianTanaman.buah],
    ringkas: 'Daun keriting ke atas dengan bercak keperakan.',
    gejala: [
      'Daun berbercak putih keperakan atau kecokelatan, terutama di balik daun.',
      'Daun muda keriting ke atas dan mengecil.',
      'Serangga sangat kecil, ramping, berwarna kuning sampai cokelat (lihat dengan kaca pembesar).',
      'Bunga rontok dan buah berbekas cokelat.',
    ],
    penyebab: 'Thrips mengisap cairan dan merusak jaringan daun. Banyak di musim kemarau.',
    tanaman: [..._cabai, 'bawang_merah', 'daun_bawang', 'tomat'],
    penanganan: [
      'Semprot air ke balik daun secara rutin.',
      'Pasang perangkap lem biru atau kuning.',
      'Potong pucuk yang rusak parah.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Jaga tanaman tidak kekurangan air di musim kemarau.',
      'Mulsa membantu mengurangi thrips yang berkembang di tanah.',
    ],
  ),
  Kendala(
    id: 'tungau',
    nama: 'Tungau (kutu merah/teklek)',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun],
    ringkas: 'Daun berbintik kuning halus, ada jaring tipis; pucuk cabai keriting ke bawah.',
    gejala: [
      'Bintik kuning halus di daun, lama-lama daun pucat seperti berdebu.',
      'Jaring halus di balik daun atau di pucuk.',
      'Pada cabai: daun muda melengkung ke bawah, menebal, dan kaku.',
    ],
    penyebab: 'Tungau sangat kecil yang mengisap cairan daun. Berkembang pesat saat panas dan kering.',
    tanaman: [..._cabai, 'terong', 'timun', 'mint', 'kacang_panjang'],
    penanganan: [
      'Semprot air ke balik daun setiap hari selama beberapa hari (tungau tidak suka basah).',
      'Buang daun yang parah.',
      _tanganiPestisida,
    ],
    pencegahan: [
      'Jaga kelembapan sekitar tanaman saat kemarau.',
      'Periksa balik daun secara rutin.',
    ],
  ),
  Kendala(
    id: 'ulat_daun',
    nama: 'Ulat daun',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun, BagianTanaman.buah],
    ringkas: 'Daun berlubang-lubang dan ada kotoran hitam kecil.',
    gejala: [
      'Daun berlubang, tinggal tulang daun, atau tepinya habis dimakan.',
      'Ada butiran kotoran hijau/hitam di daun.',
      'Kadang terlihat kelompok telur di balik daun.',
    ],
    penyebab: 'Ulat dari kupu-kupu atau ngengat (misalnya ulat grayak dan ulat krop).',
    penanganan: [
      'Ambil ulat dengan tangan pada pagi atau sore hari, juga kelompok telurnya.',
      'Periksa juga di dalam tanah dekat pangkal (ulat grayak bersembunyi siang hari).',
      'Bila banyak, pakai insektisida hayati (misalnya berbahan Bacillus thuringiensis) sesuai label.',
    ],
    pencegahan: [
      'Pasang sungkup kain kasa/paranet untuk sawi dan sayur daun.',
      'Periksa balik daun secara rutin.',
    ],
  ),
  Kendala(
    id: 'siput',
    nama: 'Siput & bekicot',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun, BagianTanaman.bibit],
    ringkas: 'Daun bolong tidak beraturan dan ada jejak lendir mengilap.',
    gejala: [
      'Lubang besar tidak beraturan di daun atau bibit habis dalam semalam.',
      'Jejak lendir mengilap di daun, pot, atau lantai.',
      'Kerusakan terjadi di malam hari atau setelah hujan.',
    ],
    penyebab: 'Siput dan bekicot yang aktif di malam hari dan saat lembap.',
    tanaman: ['sawi', 'pakcoy', 'selada', 'kangkung', 'bayam', 'kemangi'],
    penanganan: [
      'Ambil siput di malam hari dengan senter.',
      'Pasang perangkap: kulit jeruk, papan, atau daun pisang yang diletakkan di tanah; periksa pagi hari.',
      'Tabur abu kering, serbuk kayu, atau cangkang telur kasar di sekeliling pot.',
    ],
    pencegahan: [
      'Naikkan pot di atas rak.',
      'Bersihkan sampah dan tempat lembap di sekitar kebun.',
    ],
  ),
  Kendala(
    id: 'lalat_buah',
    nama: 'Lalat buah',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.buah],
    ringkas: 'Buah berlubang kecil, busuk dari dalam, dan berisi belatung.',
    gejala: [
      'Bintik atau lubang kecil di kulit buah.',
      'Buah menguning sebelum waktunya, lunak, dan busuk.',
      'Bila dibelah, ada belatung kecil.',
      'Buah rontok.',
    ],
    penyebab: 'Lalat buah meletakkan telur di dalam buah, lalu belatungnya memakan daging buah.',
    tanaman: [..._cabai, 'tomat', 'timun'],
    penanganan: [
      'Petik dan pungut semua buah yang terserang, masukkan ke kantong plastik tertutup lalu buang.',
      'Pasang perangkap botol berisi atraktan lalat buah (tersedia di toko pertanian).',
    ],
    pencegahan: [
      'Bungkus buah muda (timun, tomat) dengan kantong kertas atau plastik berlubang.',
      'Panen tepat waktu.',
    ],
  ),
  Kendala(
    id: 'pengorok_daun',
    nama: 'Pengorok daun',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun],
    ringkas: 'Garis putih berkelok-kelok seperti peta di dalam daun.',
    gejala: [
      'Garis putih atau keperakan berkelok di dalam daun.',
      'Daun yang parah mengering.',
    ],
    penyebab: 'Larva lalat kecil yang hidup dan makan di dalam jaringan daun.',
    tanaman: ['tomat', 'seledri', 'bawang_merah', 'daun_bawang', 'kacang_panjang', 'timun'],
    penanganan: [
      'Petik dan musnahkan daun yang berkelok-kelok.',
      'Pasang perangkap lem kuning untuk menangkap lalat dewasa.',
    ],
    pencegahan: [
      'Periksa daun secara rutin dan buang daun terserang sejak awal.',
    ],
  ),
  Kendala(
    id: 'kumbang_daun',
    nama: 'Kumbang daun (oteng-oteng)',
    jenis: JenisKendala.hama,
    bagian: [BagianTanaman.daun, BagianTanaman.bibit],
    ringkas: 'Kumbang kecil oranye/kuning memakan daun timun hingga berlubang.',
    gejala: [
      'Kumbang kecil berwarna oranye atau kuning di daun.',
      'Daun berlubang bulat-bulat, bibit muda bisa habis.',
    ],
    penyebab: 'Kumbang Aulacophora yang menyukai tanaman labu-labuan.',
    tanaman: ['timun'],
    penanganan: [
      'Tangkap kumbang di pagi hari saat masih lamban.',
      'Lindungi bibit muda dengan sungkup kain kasa sampai tanaman cukup besar.',
    ],
    pencegahan: [
      'Periksa bibit timun setiap hari di minggu-minggu awal.',
    ],
  ),
  // ------------------------------------------------------------ HARA
  Kendala(
    id: 'kurang_n',
    nama: 'Kekurangan nitrogen (N)',
    jenis: JenisKendala.hara,
    bagian: [BagianTanaman.daun, BagianTanaman.seluruh],
    ringkas: 'Daun tua menguning merata, tanaman pucat dan lambat tumbuh.',
    gejala: [
      'Daun paling bawah (tua) menguning merata, lalu naik ke atas.',
      'Tanaman pucat, kecil, dan pertumbuhan lambat.',
    ],
    penyebab: 'Media kurang subur, atau pupuk tercuci air hujan.',
    penanganan: [
      'Beri pupuk susulan yang mengandung N (POC, kompos, atau NPK/urea dosis kecil yang dilarutkan).',
      'Lihat panduan "Memilih & Memakai Pupuk".',
    ],
    pencegahan: [
      'Pakai media dengan kompos yang cukup.',
      'Pupuk susulan rutin sesuai jadwal di Kebunku.',
    ],
    awas: 'Daun menguning juga bisa karena terlalu banyak air atau kurang cahaya. Periksa dulu penyiraman dan cahaya.',
  ),
  Kendala(
    id: 'kurang_k',
    nama: 'Kekurangan kalium (K)',
    jenis: JenisKendala.hara,
    bagian: [BagianTanaman.daun, BagianTanaman.buah],
    ringkas: 'Tepi daun tua cokelat seperti terbakar; buah kecil dan kurang manis.',
    gejala: [
      'Tepi dan ujung daun tua menguning lalu cokelat kering seperti terbakar.',
      'Buah kecil, matang tidak merata, atau umbi kecil.',
      'Batang lemah dan mudah rebah.',
    ],
    penyebab: 'Media kurang unsur K, terutama untuk tanaman yang sedang berbuah lebat.',
    tanaman: [..._terongTerongan, 'timun', 'bawang_merah', 'okra'],
    penanganan: [
      'Beri pupuk yang angka K-nya lebih tinggi (misalnya KCl atau NPK tinggi K) sesuai label.',
      'Abu kayu/abu sekam sedikit-sedikit juga mengandung kalium.',
    ],
    pencegahan: [
      'Saat tanaman mulai berbunga, ganti ke pupuk yang P dan K-nya lebih tinggi.',
    ],
  ),
  Kendala(
    id: 'busuk_ujung_buah',
    nama: 'Busuk ujung buah',
    jenis: JenisKendala.hara,
    bagian: [BagianTanaman.buah],
    ringkas: 'Ujung bawah buah tomat/cabai menghitam, cekung, dan kering.',
    gejala: [
      'Bercak cokelat kehitaman di ujung bawah buah (bagian yang jauh dari tangkai).',
      'Bercak cekung, kering seperti kulit, kadang buah busuk setelahnya.',
      'Sering pada buah-buah pertama.',
    ],
    penyebab: 'Kekurangan kalsium di buah, sering karena penyiraman yang tidak teratur (kadang kering, kadang basah) walaupun kalsium di tanah cukup.',
    tanaman: ['tomat', ..._cabai, 'terong'],
    penanganan: [
      'Petik buah yang sudah terkena (tidak bisa pulih).',
      'Siram secara teratur dan merata, jangan sampai media kering lalu banjir.',
      'Tambahkan kapur dolomit atau cangkang telur halus ke media.',
    ],
    pencegahan: [
      'Campurkan dolomit ke media saat persiapan.',
      'Pakai mulsa agar kelembapan stabil.',
      'Jangan memupuk N terlalu banyak.',
    ],
  ),
  Kendala(
    id: 'kelebihan_pupuk',
    nama: 'Kelebihan pupuk (terbakar pupuk)',
    jenis: JenisKendala.hara,
    bagian: [BagianTanaman.daun, BagianTanaman.seluruh],
    ringkas: 'Ujung dan tepi daun cokelat kering, tanaman layu setelah dipupuk.',
    gejala: [
      'Ujung dan tepi daun cokelat kering tidak lama setelah dipupuk.',
      'Tanaman layu walaupun media basah.',
      'Kadang muncul kerak putih di permukaan media.',
    ],
    penyebab: 'Pupuk kimia terlalu pekat atau menempel di batang/akar, atau pupuk kandang yang belum matang.',
    penanganan: [
      'Siram media dengan banyak air bersih sampai air mengalir keluar dari lubang pot, untuk membilas sisa pupuk.',
      'Hentikan pemupukan 2–3 minggu.',
      'Buang butiran pupuk yang menempel di dekat batang.',
    ],
    pencegahan: [
      'Ikuti takaran pada label; lebih baik sedikit tapi rutin.',
      'Larutkan pupuk dan kocorkan, jangan ditabur menempel batang.',
      'Pakai pupuk kandang yang sudah matang.',
    ],
  ),
  // ------------------------------------------------------------ LINGKUNGAN & PERAWATAN
  Kendala(
    id: 'kebanyakan_air',
    nama: 'Kebanyakan air / akar busuk',
    jenis: JenisKendala.lingkungan,
    bagian: [BagianTanaman.akar, BagianTanaman.daun, BagianTanaman.seluruh],
    ringkas: 'Tanaman layu dan daun bawah menguning padahal media selalu basah.',
    gejala: [
      'Media selalu basah, berbau asam, kadang berlumut.',
      'Daun bawah menguning dan rontok, tanaman layu walaupun disiram.',
      'Akar cokelat, lembek, dan mudah putus (akar sehat berwarna putih).',
    ],
    penyebab: 'Penyiraman terlalu sering, wadah tanpa lubang, atau media terlalu padat sehingga akar kekurangan udara.',
    penanganan: [
      'Hentikan penyiraman sampai permukaan media mengering.',
      'Pastikan lubang pembuangan air tidak tersumbat; tambah lubang bila perlu.',
      'Bila parah, keluarkan tanaman, buang akar yang busuk, dan tanam ulang di media gembur baru.',
    ],
    pencegahan: [
      'Uji jari sebelum menyiram (lihat panduan "Menyiram dengan Benar").',
      'Pakai media gembur dengan sekam.',
      'Naikkan pot saat musim hujan.',
    ],
  ),
  Kendala(
    id: 'kekeringan',
    nama: 'Kekurangan air',
    jenis: JenisKendala.lingkungan,
    bagian: [BagianTanaman.seluruh, BagianTanaman.daun],
    ringkas: 'Daun layu dan tidak segar kembali di sore hari, media kering.',
    gejala: [
      'Daun layu terkulai dan tidak segar lagi di sore atau pagi hari.',
      'Media kering, keras, dan menjauh dari dinding pot.',
      'Daun bawah mengering, bunga rontok.',
    ],
    penyebab: 'Penyiraman kurang, pot terlalu kecil, atau terkena panas berlebihan.',
    penanganan: [
      'Siram perlahan sampai seluruh media basah dan air keluar dari lubang bawah.',
      'Bila media sangat kering dan air langsung lewat, rendam pot dalam ember air 15–30 menit.',
      'Pindahkan ke tempat agak teduh sementara.',
    ],
    pencegahan: [
      'Pakai mulsa.',
      'Pindahkan tanaman besar ke wadah yang lebih besar.',
      'Siram pagi dan sore saat kemarau.',
    ],
    awas: 'Layu sedikit di siang terik lalu segar lagi di sore hari itu normal, bukan tanda kekurangan air.',
  ),
  Kendala(
    id: 'kurang_cahaya',
    nama: 'Kurang cahaya (etiolasi)',
    jenis: JenisKendala.lingkungan,
    bagian: [BagianTanaman.bibit, BagianTanaman.batang, BagianTanaman.seluruh],
    ringkas: 'Batang kurus memanjang, pucat, mudah rebah, dan tidak berbuah.',
    gejala: [
      'Batang kurus, panjang, dan lemah; jarak antardaun jauh.',
      'Daun kecil dan hijau pucat.',
      'Tanaman condong ke arah cahaya.',
      'Sayur buah jarang berbunga atau berbuah.',
    ],
    penyebab: 'Sinar matahari langsung kurang dari kebutuhan tanaman.',
    penanganan: [
      'Pindahkan ke tempat yang kena matahari lebih lama (minimal 4–6 jam).',
      'Pindahkan bertahap agar daun tidak terbakar.',
      'Bibit yang terlanjur panjang bisa ditanam sedikit lebih dalam saat pindah tanam (untuk tomat).',
    ],
    pencegahan: [
      'Segera pindahkan semaian ke tempat terang begitu benih berkecambah.',
      'Lihat panduan "Memilih Lokasi & Cahaya".',
    ],
  ),
  Kendala(
    id: 'terbakar_matahari',
    nama: 'Terbakar matahari',
    jenis: JenisKendala.lingkungan,
    bagian: [BagianTanaman.daun, BagianTanaman.buah],
    ringkas: 'Bercak putih pucat atau cokelat kering di daun/buah yang menghadap matahari.',
    gejala: [
      'Bercak putih, pucat, atau cokelat kering di bagian yang terkena sinar langsung.',
      'Sering muncul setelah tanaman dipindah dari tempat teduh ke tempat terik.',
      'Pada buah: bercak pucat lembek di sisi yang menghadap matahari.',
    ],
    penyebab: 'Perubahan cahaya yang mendadak atau panas terik berlebihan.',
    penanganan: [
      'Beri naungan sementara (paranet atau kain tipis) di siang hari.',
      'Daun yang terbakar boleh dibiarkan selama masih ada bagian hijau.',
    ],
    pencegahan: [
      'Biasakan bibit dengan matahari secara bertahap.',
      'Jangan memangkas daun yang melindungi buah terlalu banyak.',
    ],
  ),
  Kendala(
    id: 'bunga_rontok',
    nama: 'Bunga rontok, tidak jadi buah',
    jenis: JenisKendala.lingkungan,
    bagian: [BagianTanaman.buah],
    ringkas: 'Tanaman berbunga tetapi bunga rontok sebelum menjadi buah.',
    gejala: [
      'Bunga layu dan rontok bersama tangkainya.',
      'Buah kecil menguning lalu rontok.',
    ],
    penyebab: 'Bisa karena suhu terlalu panas, kekurangan air, kurang unsur P/K, hujan terus-menerus, kurang penyerbukan, atau serangan thrips.',
    tanaman: [..._terongTerongan, 'timun', 'kacang_panjang', 'okra'],
    penanganan: [
      'Siram teratur, jangan sampai kekeringan.',
      'Beri pupuk yang P dan K-nya lebih tinggi saat berbunga.',
      'Periksa thrips di dalam bunga.',
      'Untuk timun dan tomat, bantu penyerbukan: goyang ringan tanaman tomat di pagi hari, atau oles serbuk sari bunga jantan timun ke bunga betina dengan kuas.',
    ],
    pencegahan: [
      'Jangan memupuk N berlebihan saat berbunga (tanaman jadi rimbun daun tapi sedikit buah).',
      'Tanam tanaman berbunga di sekitar kebun untuk mengundang lebah.',
    ],
  ),
];

Kendala? kendalaById(String id) {
  for (final k in daftarKendala) {
    if (k.id == id) return k;
  }
  return null;
}

/// Kendala yang khusus disebut untuk tanaman ini (tidak termasuk kendala umum).
List<Kendala> kendalaKhusus(String tanamanId) =>
    daftarKendala.where((k) => k.tanaman.contains(tanamanId)).toList();
