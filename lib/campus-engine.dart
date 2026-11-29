// campus_engine.dart
// Jalankan: dart run campus_engine.dart

// ============================================================
// 1. MODEL OOP & SOUND NULL SAFETY
// ============================================================

class MataKuliah {
  final String kode;
  final String nama;
  final String hari;
  final int jamMulai;
  final int sks;
  final double? nilaiAkhir; // null = nilai belum keluar

  MataKuliah({
    required this.kode,
    required this.nama,
    required this.hari,
    required this.jamMulai,
    required this.sks,
    this.nilaiAkhir,
  });

  @override
  String toString() =>
      '[$kode] $nama | $hari jam $jamMulai | $sks SKS | nilai: ${nilaiAkhir ?? "-"}';
}

class TugasKuliah {
  final String id;
  final String judul;
  final String kodeMk;
  final int prioritas; // 1 = Tinggi, 2 = Sedang, 3 = Rendah
  final bool isSelesai;

  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.kodeMk,
    required this.prioritas,
    this.isSelesai = false,
  });

  TugasKuliah copyWith({
    String? id,
    String? judul,
    String? kodeMk,
    int? prioritas,
    bool? isSelesai,
  }) {
    return TugasKuliah(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      kodeMk: kodeMk ?? this.kodeMk,
      prioritas: prioritas ?? this.prioritas,
      isSelesai: isSelesai ?? this.isSelesai,
    );
  }

  String get labelPrioritas {
    switch (prioritas) {
      case 1:
        return 'Tinggi';
      case 2:
        return 'Sedang';
      default:
        return 'Rendah';
    }
  }

  @override
  String toString() =>
      '[$id] $judul ($kodeMk) | prioritas: $labelPrioritas | selesai: $isSelesai';
}

// ============================================================
// 2. ASYNCHRONOUS (simulasi server)
// ============================================================

Future<List<MataKuliah>> fetchKrsServer() async {
  await Future.delayed(const Duration(seconds: 1));
  return [
    MataKuliah(
        kode: 'IF101', nama: 'Mobile 1', hari: 'Senin', jamMulai: 8, sks: 3, nilaiAkhir: 3.7),
    MataKuliah(
        kode: 'IF102', nama: 'Basis Data', hari: 'Senin', jamMulai: 8, sks: 3, nilaiAkhir: 3.0),
    MataKuliah(
        kode: 'IF103', nama: 'Pemrograman Web 2', hari: 'Selasa', jamMulai: 10, sks: 4, nilaiAkhir: 4.0),
    MataKuliah(
        kode: 'IF104', nama: 'Jaringan Komputer', hari: 'Rabu', jamMulai: 13, sks: 2),
  ];
}

Future<List<TugasKuliah>> fetchTugasServer({bool gagal = false}) async {
  await Future.delayed(const Duration(milliseconds: 1500));
  if (gagal) {
    throw Exception('Server tugas tidak merespons (timeout)');
  }
  return const [
    TugasKuliah(id: 'T1', judul: 'Task Management App', kodeMk: 'IF101', prioritas: 1),
    TugasKuliah(id: 'T2', judul: 'Rangkuman Normalisasi', kodeMk: 'IF102', prioritas: 3),
    TugasKuliah(id: 'T3', judul: 'Proyek Laravel', kodeMk: 'IF103', prioritas: 2),
    TugasKuliah(id: 'T4', judul: 'Laporan Subnetting', kodeMk: 'IF104', prioritas: 1),
  ];
}

// ============================================================
// 3. CAMPUS ENGINE
// ============================================================

class CampusEngine {
  List<MataKuliah> _krs = [];
  List<TugasKuliah> _tugas = [];

  // Getter read-only supaya list private tidak bisa diubah dari luar
  List<MataKuliah> get krs => List.unmodifiable(_krs);
  List<TugasKuliah> get tugas => List.unmodifiable(_tugas);

  /// Ambil data KRS & tugas secara paralel.
  /// Total waktu ~1,5 detik (bukan 2,5 detik) karena keduanya jalan bersamaan.
  Future<void> inisialisasiData({bool simulasiGagal = false}) async {
    try {
      final hasil = await Future.wait<Object>([
        fetchKrsServer(),
        fetchTugasServer(gagal: simulasiGagal),
      ]);

      // Assign hanya jika KEDUANYA sukses (data tidak setengah-setengah)
      // List.of() = salinan yang bisa diubah (list const dari server tidak bisa diubah)
      _krs = List.of(hasil[0] as List<MataKuliah>);
      _tugas = List.of(hasil[1] as List<TugasKuliah>);
      print('Data berhasil dimuat: ${_krs.length} matkul, ${_tugas.length} tugas.');
    } catch (e) {
      print('Gagal memuat data: $e');
    }
  }

  /// Deteksi 2 matkul dengan hari & jamMulai yang sama.
  List<String> cekJadwalBentrok() {
    final pesan = <String>[];
    for (int i = 0; i < _krs.length; i++) {
      for (int j = i + 1; j < _krs.length; j++) {
        final a = _krs[i];
        final b = _krs[j];
        if (a.hari.toLowerCase() == b.hari.toLowerCase() &&
            a.jamMulai == b.jamMulai) {
          pesan.add(
              'BENTROK: ${a.nama} (${a.kode}) vs ${b.nama} (${b.kode}) '
              'pada ${a.hari} jam ${a.jamMulai}');
        }
      }
    }
    return pesan;
  }

  /// IPK = sum(sks * nilai) / sum(sks), hanya untuk matkul yang sudah bernilai.
  double hitungIpk() {
    final bernilai = _krs.where((m) => m.nilaiAkhir != null);

    final totalSks = bernilai.fold<int>(0, (sum, m) => sum + m.sks);
    if (totalSks == 0) return 0.0; // aman dari pembagian nol

    final totalBobot =
        bernilai.fold<double>(0.0, (sum, m) => sum + m.sks * m.nilaiAkhir!);

    return totalBobot / totalSks;
  }

  /// Ubah status tugas lewat copyWith (tanpa mutasi objek lama).
  void tandaiTugasSelesai(String id) {
    final index = _tugas.indexWhere((t) => t.id == id);
    if (index == -1) {
      throw ArgumentError('Tugas dengan id "$id" tidak ditemukan');
    }
    _tugas[index] = _tugas[index].copyWith(isSelesai: true);
  }

  /// Tugas belum selesai, urut prioritas 1 -> 3.
  List<TugasKuliah> tugasBelumSelesaiTerurut() {
    final hasil = _tugas.where((t) => !t.isSelesai).toList();
    hasil.sort((a, b) {
      final byPrioritas = a.prioritas.compareTo(b.prioritas);
      return byPrioritas != 0 ? byPrioritas : a.id.compareTo(b.id);
    });
    return hasil;
  }
}

// ============================================================
// DEMO
// ============================================================

Future<void> main() async {
  final engine = CampusEngine();

  // Skenario sukses
  print('--- Memuat data (paralel) ---');
  final mulai = DateTime.now();
  await engine.inisialisasiData();
  print('Selesai dalam ${DateTime.now().difference(mulai).inMilliseconds} ms\n');

  print('--- KRS ---');
  engine.krs.forEach(print);

  print('\n--- Cek Bentrok ---');
  final bentrok = engine.cekJadwalBentrok();
  print(bentrok.isEmpty ? 'Tidak ada bentrok' : bentrok.join('\n'));

  print('\n--- IPK ---');
  print('IPK: ${engine.hitungIpk().toStringAsFixed(2)}');

  print('\n--- Tugas belum selesai (terurut) ---');
  engine.tugasBelumSelesaiTerurut().forEach(print);

  print('\n--- Tandai T1 selesai ---');
  engine.tandaiTugasSelesai('T1');
  engine.tugasBelumSelesaiTerurut().forEach(print);

  // Skenario gagal
  print('\n--- Simulasi server tugas gagal ---');
  final engineGagal = CampusEngine();
  await engineGagal.inisialisasiData(simulasiGagal: true);
  print('KRS terisi: ${engineGagal.krs.length}, IPK: ${engineGagal.hitungIpk()}');
}