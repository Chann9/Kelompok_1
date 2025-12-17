import 'dart:io';
import 'package:project_pbo/data_salon.dart';
import 'package:project_pbo/class/pelanggan.dart';

class PelangganService {
  // GENERATE ID PELANGGAN OTOMATIS
  String generateIdPelanggan() {
    DateTime now = DateTime.now();
    int day = now.day;
    int month = now.month;
    int year = now.year % 100;

    const bulanAbjad = {
      1: "A", 2: "B", 3: "C", 4: "D", 5: "E", 6: "F",
      7: "G", 8: "H", 9: "I", 10: "J", 11: "K", 12: "L"
    };

    String hurufBulan = bulanAbjad[month]!;

    // Urutan = jumlah pelanggan di bulan ini
    int urutan = SalonData.pelangganList.length + 1;

    return "$day$hurufBulan$year$urutan";
  }

  void tambahPelanggan({
    required String nama,
    required String email,
    required String alamat,
    required String nomorTelepon,
    required String username,
    required String password,
  }) {
    String idBaru = generateIdPelanggan();

    var pelanggan = Pelanggan(
      idBaru,
      username,
      password,
      nama,
      email,
      alamat,
      nomorTelepon,
    );

    SalonData.pelangganList.add(pelanggan);
    print("✔ Pelanggan ${pelanggan.nama} ditambahkan dengan ID $idBaru");
  }

  void buatAkunPelanggan() {
    print("\n=== BUAT AKUN PELANGGAN ===");

    stdout.write("Nama lengkap : ");
    String nama = stdin.readLineSync() ?? "";

    stdout.write("Email : ");
    String email = stdin.readLineSync() ?? "";

    stdout.write("Alamat : ");
    String alamat = stdin.readLineSync() ?? "";

    stdout.write("Nomor telepon : ");
    String telp = stdin.readLineSync() ?? "";

    stdout.write("Username : ");
    String username = stdin.readLineSync() ?? "";

    stdout.write("Password : ");
    String password = stdin.readLineSync() ?? "";

    String id = generateIdPelanggan();

    Pelanggan p = Pelanggan(
      id,
      username,
      password,
      nama,
      email,
      alamat,
      telp,
    );

    SalonData.pelangganList.add(p);

    print("\n✔ Akun berhasil dibuat!");
    print("ID Pelanggan kamu: $id");
  }

  // =========== READ ===========
  void tampilkanPelanggan() {
    if (SalonData.pelangganList.isEmpty) {
      print("Belum ada data pelanggan.");
      return;
    }

    for (var p in SalonData.pelangganList) {
      p.tampilkanInfo();
    }
  }

  // =========== DELETE ===========
  void hapusPelanggan(String id) {
    int before = SalonData.pelangganList.length;
    SalonData.pelangganList.removeWhere((p) => p.idPelanggan == id);

    if (SalonData.pelangganList.length < before) {
      print("✔ Pelanggan berhasil dihapus.");
    } else {
      print("❌ Pelanggan tidak ditemukan.");
    }
  }

  // =========== LOGIN (USERNAME + PASSWORD) ===========
  Pelanggan? login(String username, String password) {
    try {
      return SalonData.pelangganList.firstWhere(
        (p) => p.username == username && p.password == password,
      );
    } catch (_) {
      return null;
    }
  }
}
