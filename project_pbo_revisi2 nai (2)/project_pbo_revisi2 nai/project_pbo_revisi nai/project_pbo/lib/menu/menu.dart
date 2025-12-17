import 'dart:io';
import 'package:project_pbo/data_salon.dart';
import 'package:project_pbo/class/pelanggan.dart';
import 'package:project_pbo/class/pegawai.dart';
import 'package:project_pbo/class/treatment.dart';
import 'package:project_pbo/services/pelanggan_s.dart';
import 'package:project_pbo/services/pegawai_s.dart';
import 'package:project_pbo/services/transaksi_s.dart';

class Menu {
  final PelangganService pelangganService = PelangganService();
  final PegawaiService pegawaiService = PegawaiService();
  final TransaksiService transaksiService = TransaksiService();

  List<Treatment> keranjang = [];

  // =============================================================
  // MENU UTAMA
  // =============================================================
  void tampilkanMenu() {
    while (true) {
      print("\n===== SALON BEAUTY APP =====");
      print("1. Masuk sebagai Pelanggan");
      print("2. Login Pegawai");
      print("0. Keluar");

      stdout.write("Pilih: ");
      String pilih = stdin.readLineSync() ?? '';

      switch (pilih) {
        case '1':
          menuPel();
          break;
        case '2':
          loginPegawai();
          break;
        case '0':
          print("Keluar...");
          return;
        default:
          print("Pilihan salah!");
      }
    }
  }

  void menuPel() {
  while (true) {
    print("\n=== MENU PELANGGAN ===");
    print("1. Login");
    print("2. Buat Akun");
    print("3. Kembali");

    stdout.write("Pilih menu: ");
    int pilih = int.parse(stdin.readLineSync() ?? '0');

    switch (pilih) {
      case 1:
        loginPelanggan();
        break;
      case 2: 
        pelangganService.buatAkunPelanggan();  
        break;
      case 3:
        return;
      default:
        print("Pilihan tidak valid!");
      }
    }
  }

  // =============================================================
  // LOGIN PELANGGAN
  // =============================================================
  void loginPelanggan() {
    print("\n=== LOGIN PELANGGAN ===");

    stdout.write("Username : ");
    String username = stdin.readLineSync() ?? '';

    stdout.write("Password : ");
    String password = stdin.readLineSync() ?? '';

    Pelanggan? pelanggan = pelangganService.login(username, password);

    if (pelanggan == null) {
      print("❌ Username atau password salah!");
      return;
    }

    print("✔ Selamat datang, ${pelanggan.nama}!");
    menuPelanggan(pelanggan);
  }

  // =============================================================
  // LOGIN PEGAWAI
  // =============================================================
  void loginPegawai() {
    if (SalonData.pegawaiList.isEmpty) {
      print("Belum ada pegawai.");
      return;
    }

    print("\n=== LOGIN PEGAWAI ===");
    stdout.write("Masukkan ID Pegawai: ");
    String id = stdin.readLineSync() ?? '';

    Pegawai? pegawai;
    try {
      pegawai = SalonData.pegawaiList.firstWhere((p) => p.idPegawai == id);
    } catch (e) {
      pegawai = null;
    }

    if (pegawai == null) {
      print("❌ ID pegawai tidak ditemukan.");
      return;
    }

    print("✔ Selamat datang, ${pegawai.nama}!");
    menuKaryawan();
  }

  // =============================================================
  // MENU PELANGGAN
  // =============================================================
  void menuPelanggan(Pelanggan p) {
    while (true) {
      print("\n--- MENU PELANGGAN ---");
      print("1. Lihat Treatment");
      print("2. Tambah Treatment ke Keranjang");
      print("3. Lihat Keranjang");
      print("4. Checkout & Pembayaran");
      print("5. Riwayat Transaksi");
      print("0. Kembali");

      stdout.write("Pilih: ");
      String pilih = stdin.readLineSync() ?? '';

      switch (pilih) {
        case '1':
          lihatTreatment();
          break;
        case '2':
          tambahKeKeranjang();
          break;
        case '3':
          menuKeranjang();
          break;
        case '4':
          menuCheckout(p);
          break;
        case '5':
          lihatRiwayat(p.idPelanggan);
          break;
        case '0':
          keranjang.clear();
          return;
        default:
          print("Pilihan salah!");
      }
    }
  }

  // =============================================================
  // LIHAT TREATMENT
  // =============================================================
  void lihatTreatment() {
    if (SalonData.treatmentList.isEmpty) {
      print("Belum ada treatment.");
      return;
    }

    print("\n=== DAFTAR TREATMENT ===");
    for (var i = 0; i < SalonData.treatmentList.length; i++) {
      var t = SalonData.treatmentList[i];
      print("${i + 1}. ${t.nama} - Rp ${t.harga}");
    }
  }

  // =============================================================
  // TAMBAH KE KERANJANG
  // =============================================================
  void tambahKeKeranjang() {
    if (SalonData.treatmentList.isEmpty) {
      print("Belum ada treatment.");
      return;
    }

    lihatTreatment();

    stdout.write("\nPilih nomor treatment: ");
    int nomor = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (nomor < 1 || nomor > SalonData.treatmentList.length) {
      print("❌ Nomor tidak valid!");
      return;
    }

    var treatment = SalonData.treatmentList[nomor - 1];
    keranjang.add(treatment);

    print("✔ ${treatment.nama} ditambahkan ke keranjang!");
  }

  // =============================================================
  // MENU KERANJANG
  // =============================================================
  void menuKeranjang() {
    print("\n=== KERANJANG ===");

    if (keranjang.isEmpty) {
      print("Keranjang kosong.");
      return;
    }

    for (int i = 0; i < keranjang.length; i++) {
      print("${i + 1}. ${keranjang[i].nama} - Rp ${keranjang[i].harga}");
    }

    print("\n1. Hapus item");
    print("0. Kembali");
    stdout.write("Pilih: ");
    String pilih = stdin.readLineSync() ?? '';

    if (pilih == '1') {
      stdout.write("Hapus nomor: ");
      int hapus = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

      if (hapus > 0 && hapus <= keranjang.length) {
        print("✔ ${keranjang[hapus - 1].nama} dihapus.");
        keranjang.removeAt(hapus - 1);
      } else {
        print("Nomor tidak valid.");
      }
    }
  }

  // =============================================================
  // CHECKOUT & PEMBAYARAN
  // =============================================================
  void menuCheckout(Pelanggan p) {
    if (keranjang.isEmpty) {
      print("Keranjang kosong, tidak bisa checkout.");
      return;
    }

    print("\n=== CHECKOUT ===");
    int total = keranjang.fold(0, (sum, t) => sum + t.harga);

    for (var t in keranjang) {
      print("- ${t.nama} : Rp ${t.harga}");
    }

    print("\nTotal bayar: Rp $total");

    stdout.write("Nominal bayar: ");
    int bayar = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (bayar < total) {
      print("❌ Uang tidak cukup!");
      return;
    }

    int kembalian = bayar - total;
    print("✔ Pembayaran berhasil! Kembalian: Rp $kembalian");

    for (var t in keranjang) {
      var pegawai = SalonData.pegawaiList[
          DateTime.now().millisecondsSinceEpoch % SalonData.pegawaiList.length];

      transaksiService.buatTransaksi(
        idPelanggan: p.idPelanggan,
        idPegawai: pegawai.idPegawai,
        idTreatment: t.id,
      );
    }

    int poin = (total ~/ 10000);
    p.tambahPoin(poin);
    print("✔ Kamu dapat $poin poin!");

    keranjang.clear();
  }

  // =============================================================
  // RIWAYAT TRANSAKSI
  // =============================================================
  void lihatRiwayat(String idP) {
    var list = SalonData.transaksiList
        .where((t) => t.pelanggan.idPelanggan == idP)
        .toList();

    if (list.isEmpty) {
      print("Belum ada transaksi.");
      return;
    }

    for (var trx in list) {
      print("${trx.idTransaksi} | ${trx.treatment.nama} | Rp ${trx.treatment.harga}");
    }
  }

  // =============================================================
  // MENU PEGAWAI
  // =============================================================
  void menuKaryawan() {
    while (true) {
      print("\n--- MENU PEGAWAI ---");
      print("1. Tambah Pelanggan");
      print("2. Tambah Pegawai");
      print("3. Buat Transaksi");
      print("4. Lihat Semua Data");
      print("5. Update Data Pelanggan");
      print("6. Hapus Pelanggan");
      print("7. Hapus Pegawai");
      print("8. Hapus Transaksi");
      print("9. Logout (Kembali ke Menu Utama)");

      stdout.write("Pilih: ");
      String pilih = stdin.readLineSync() ?? '';

      switch (pilih) {
        case '1':
          tambahPelangganMenu();
          break;
        case '2':
          tambahPegawaiMenu();
          break;
        case '3':
          buatTransaksiMenu();
          break;
        case '4':
          lihatSemuaData();
          break;
        case '5':
          updateDataPelangganMenu();
          break;
        case '6':
          hapusPelangganMenu();
          break;
        case '7':
          hapusPegawaiMenu();
          break;
        case '8':
          hapusTransaksiMenu();
          break;
        case '9':
          print("Logout...");
          return;
        default:
          print("Pilihan salah!");
      }
    }
  }

  // =============================================================
  // FUNGSI MENU PEGAWAI
  // =============================================================
  void tambahPelangganMenu() {
    stdout.write("Nama: ");
    String nama = stdin.readLineSync() ?? '';
    stdout.write("Email: ");
    String email = stdin.readLineSync() ?? '';
    stdout.write("Alamat: ");
    String alamat = stdin.readLineSync() ?? '';
    stdout.write("Nomor Telepon: ");
    String nomor = stdin.readLineSync() ?? '';
    stdout.write("Username: ");
    String username = stdin.readLineSync() ?? '';
    stdout.write("Password: ");
    String password = stdin.readLineSync() ?? '';

    pelangganService.tambahPelanggan(
      nama: nama,
      email: email,
      alamat: alamat,
      nomorTelepon: nomor,
      username: username,
      password: password,
    );
  }

  void tambahPegawaiMenu() {
    stdout.write("Nama: ");
    String nama = stdin.readLineSync() ?? '';
    stdout.write("Email: ");
    String email = stdin.readLineSync() ?? '';
    stdout.write("Alamat: ");
    String alamat = stdin.readLineSync() ?? '';
    stdout.write("Nomor Telepon: ");
    String nomor = stdin.readLineSync() ?? '';
    stdout.write("Divisi: ");
    String divisi = stdin.readLineSync() ?? '';
    stdout.write("ID Pegawai: ");
    String id = stdin.readLineSync() ?? '';

    var pegawai = Pegawai(
        id,
        nama,
        email,
        alamat,
        nomor,
        divisi,
      );


    SalonData.pegawaiList.add(pegawai);
    print("✔ Pegawai $nama berhasil ditambahkan!");
  }

  void buatTransaksiMenu() {
  if (SalonData.pelangganList.isEmpty || 
      SalonData.pegawaiList.isEmpty || 
      SalonData.treatmentList.isEmpty) {
    print("Pelanggan, pegawai atau treatment masih kosong.");
    return;
  }

  print("\n=== DAFTAR PELANGGAN ===");
  for (var i = 0; i < SalonData.pelangganList.length; i++) {
    print("${i + 1}. ${SalonData.pelangganList[i].nama}");
  }

  stdout.write("Pilih nomor pelanggan: ");
  int pilihPelanggan = int.parse(stdin.readLineSync() ?? '0');

  if (pilihPelanggan < 1 || pilihPelanggan > SalonData.pelangganList.length) {
    print("❌ Nomor pelanggan tidak valid!");
    return;
  }

  var pelanggan = SalonData.pelangganList[pilihPelanggan - 1];

  print("\n=== DAFTAR PEGAWAI ===");
  for (var i = 0; i < SalonData.pegawaiList.length; i++) {
    print("${i + 1}. ${SalonData.pegawaiList[i].nama} (${SalonData.pegawaiList[i].divisi})");
  }

  stdout.write("Pilih nomor pegawai: ");
  int pilihPegawai = int.parse(stdin.readLineSync() ?? '0');

  if (pilihPegawai < 1 || pilihPegawai > SalonData.pegawaiList.length) {
    print("❌ Nomor pegawai tidak valid!");
    return;
  }

  var pegawai = SalonData.pegawaiList[pilihPegawai - 1];

  print("\n=== DAFTAR TREATMENT ===");
  for (var i = 0; i < SalonData.treatmentList.length; i++) {
    print("${i + 1}. ${SalonData.treatmentList[i].nama} - Rp ${SalonData.treatmentList[i].harga}");
  }

  stdout.write("Pilih nomor treatment: ");
  int pilihTreatment = int.parse(stdin.readLineSync() ?? '0');

  if (pilihTreatment < 1 || pilihTreatment > SalonData.treatmentList.length) {
    print("❌ Nomor treatment tidak valid!");
    return;
  }

  var treatment = SalonData.treatmentList[pilihTreatment - 1];

  transaksiService.buatTransaksi(
    idPelanggan: pelanggan.idPelanggan,
    idPegawai: pegawai.idPegawai,
    idTreatment: treatment.id,
  );

  print("✔ Transaksi berhasil untuk pelanggan ${pelanggan.nama}!");
}


  void lihatSemuaData() {
    print("\n--- PELANGGAN ---");
    for (var p in SalonData.pelangganList) {
      print("${p.nama} | ${p.email} | ${p.alamat} | ${p.nomorTelepon}");
    }

    print("\n--- PEGAWAI ---");
    for (var p in SalonData.pegawaiList) {
      print("${p.nama} | ${p.email} | ${p.alamat} | ${p.nomorTelepon} | ${p.divisi}");
    }

    print("\n--- TREATMENT ---");
    for (var t in SalonData.treatmentList) {
      print("${t.id} | ${t.nama} | Rp${t.harga}");
    }

    print("\n--- TRANSAKSI ---");
    for (var trx in SalonData.transaksiList) {
      print("${trx.idTransaksi} | ${trx.pelanggan.nama} | ${trx.pegawai.nama} | ${trx.treatment.nama}");
    }
  }

  void updateDataPelangganMenu() {
  if (SalonData.pelangganList.isEmpty) {
    print("Belum ada pelanggan.");
    return;
  }

  print("\n=== DAFTAR PELANGGAN ===");
  for (var i = 0; i < SalonData.pelangganList.length; i++) {
    print("${i + 1}. ${SalonData.pelangganList[i].nama}");
  }

  stdout.write("Pilih nomor pelanggan yang akan diupdate: ");
  int pilih = int.parse(stdin.readLineSync() ?? '0');

  if (pilih < 1 || pilih > SalonData.pelangganList.length) {
    print("❌ Nomor pelanggan tidak valid!");
    return;
  }

  var pelanggan = SalonData.pelangganList[pilih - 1];


  stdout.write("Nama baru (${pelanggan.nama}): ");
  String nama = stdin.readLineSync() ?? pelanggan.nama;
  stdout.write("Email baru (${pelanggan.email}): ");
  String email = stdin.readLineSync() ?? pelanggan.email;
  stdout.write("Alamat baru (${pelanggan.alamat}): ");
  String alamat = stdin.readLineSync() ?? pelanggan.alamat;
  stdout.write("Nomor Telepon baru (${pelanggan.nomorTelepon}): ");
  String nomor = stdin.readLineSync() ?? pelanggan.nomorTelepon;

  pelanggan.nama = nama;
  pelanggan.email = email;
  pelanggan.alamat = alamat;
  pelanggan.nomorTelepon = nomor;

  print("✔ Data pelanggan ${pelanggan.nama} berhasil diperbarui!");
}


  void hapusPelangganMenu() {
  if (SalonData.pelangganList.isEmpty) {
    print("Belum ada pelanggan.");
    return;
  }

  print("\n=== DAFTAR PELANGGAN ===");
  for (var i = 0; i < SalonData.pelangganList.length; i++) {
    print("${i + 1}. ${SalonData.pelangganList[i].nama}");
  }

  stdout.write("Pilih nomor pelanggan yang akan dihapus: ");
  int pilih = int.parse(stdin.readLineSync() ?? '0');

  if (pilih < 1 || pilih > SalonData.pelangganList.length) {
    print("❌ Nomor pelanggan tidak valid!");
    return;
  }

  var pelanggan = SalonData.pelangganList[pilih - 1];
  SalonData.pelangganList.removeAt(pilih - 1);

  print("✔ Pelanggan ${pelanggan.nama} berhasil dihapus!");
}


  void hapusPegawaiMenu() {
    stdout.write("Masukkan ID Pegawai yang akan dihapus: ");
    String id = stdin.readLineSync() ?? '';
    int before = SalonData.pegawaiList.length;
    SalonData.pegawaiList.removeWhere((p) => p.idPegawai == id);
    if (SalonData.pegawaiList.length < before) {
      print("✔ Pegawai berhasil dihapus.");
    } else {
      print("❌ Pegawai tidak ditemukan.");
    }
  }

  void hapusTransaksiMenu() {
    stdout.write("Masukkan ID Transaksi yang akan dihapus: ");
    String id = stdin.readLineSync() ?? '';
    transaksiService.hapusTransaksi(id);
  }
}