// Video 02: Dart (Variable, Tipe Data, Condition, Function)
// Jalankan di DartPad (dartpad.dev) atau: dart run dart_dasar.dart

void main() {
  // ===== 1. Variabel & Tipe Data =====
  var mahasiswa = 'Jejen'; // tipe otomatis (String)
  String mahasiswaLogin = 'Aan';
  var umur = 20;
  int semester = 3;
  double ipk = 3.8;
  bool benar = true;
  bool salah = false;

  // List (array)
  List<String> jurusan = ['Teknik Informatika', 'Sistem Informasi', 'DKV'];

  // Map (key-value)
  Map<String, dynamic> kelas = {
    'nama': 'BBM',
    'kelas': 'T2',
  };

  print('Mahasiswa: $mahasiswa, Login: $mahasiswaLogin, Umur: $umur');
  print('Semester: $semester, IPK: $ipk');
  print('Benar: $benar, Salah: $salah');
  print('Jurusan: $jurusan');
  print('Jurusan pertama: ${jurusan[0]}');
  print('Kelas: ${kelas['nama']}');

  // ===== 2. Operator =====
  int a = 9;
  int b = 7;

  // Aritmatika
  print('Tambah: ${a + b}');
  print('Kurang: ${a - b}');
  print('Bagi: ${a / b}');
  print('Kali: ${a * b}');

  // Perbandingan
  print('a > b: ${a > b}');
  print('a < b: ${a < b}');
  print('a >= b: ${a >= b}');
  print('a <= b: ${a <= b}');

  // ===== 3. Conditional =====
  int nilai = 80;

  if (nilai >= 80) {
    print('Nilai: A');
  } else if (nilai >= 50) {
    print('Nilai: B');
  } else {
    print('Tidak Lulus');
  }

  // Conditional expression (ternary)
  nilai >= 80 ? print('Nilai A') : print('Bukan Nilai A');

  // ===== 4. Function =====
  // Positional argument + optional parameter
  print('Hitung 1: ${hitungNilai1(75, 90)}');
  print('Hitung 1 (3 mapel): ${hitungNilai1(75, 90, 80)}');

  // Named argument
  print('Hitung 2: ${hitungNilai2(mapel1: 50, mapel2: 2)}');

  // Void function (tanpa return)
  hitungNilai3(80, 85);
}

// Function dengan return value + optional parameter [ ]
int hitungNilai1(int mapel1, int mapel2, [int? mapel3]) {
  int nilaiAkhir = mapel1 + mapel2 + (mapel3 ?? 0);
  return nilaiAkhir;
}

// Function dengan named argument { }
double hitungNilai2({required int mapel1, required int mapel2}) {
  return mapel1 / mapel2;
}

// Void function
void hitungNilai3(int mapel1, int mapel2) {
  int nilaiAkhir = mapel1 + mapel2;
  print('Output Void Function: $nilaiAkhir');
}