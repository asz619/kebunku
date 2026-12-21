const _bulan = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
const _bulanPanjang = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
];
const _hari = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];

/// Tanggal hari ini tanpa jam.
DateTime hariIni() {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day);
}

DateTime tanpaJam(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime tambahHari(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

/// Selisih hari kalender dari [a] ke [b] (b - a).
int selisihHari(DateTime a, DateTime b) =>
    DateTime.utc(b.year, b.month, b.day).difference(DateTime.utc(a.year, a.month, a.day)).inDays;

String tgl(DateTime d) => '${d.day} ${_bulan[d.month - 1]} ${d.year}';

String tglPanjang(DateTime d) => '${_hari[d.weekday - 1]}, ${d.day} ${_bulanPanjang[d.month - 1]} ${d.year}';

/// "hari ini", "besok", "3 hari lagi", "2 hari lalu".
String relatif(DateTime d) {
  final s = selisihHari(hariIni(), d);
  if (s == 0) return 'hari ini';
  if (s == 1) return 'besok';
  if (s == -1) return 'kemarin';
  if (s > 0) return '$s hari lagi';
  return '${-s} hari lalu';
}

/// Angka dengan pemisah ribuan titik dan maksimal [desimal] angka di belakang koma.
String angka(num n, {int desimal = 1}) {
  var s = n.toStringAsFixed(desimal);
  if (s.contains('.')) {
    s = s.replaceFirst(RegExp(r'0+$'), '');
    if (s.endsWith('.')) s = s.substring(0, s.length - 1);
  }
  final bagian = s.split('.');
  final bulat = bagian[0].replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
  return bagian.length > 1 ? '$bulat,${bagian[1]}' : bulat;
}

String berat(double gram) => gram >= 1000 ? '${angka(gram / 1000, desimal: 2)} kg' : '${angka(gram, desimal: 0)} g';

/// Membaca angka yang diketik pengguna ("1,5" atau "1.5").
double? bacaAngka(String s) => double.tryParse(s.trim().replaceAll(',', '.'));
