import 'package:project_pbo/data_salon.dart';
import 'package:project_pbo/class/pegawai.dart';

class PegawaiService {
  void tambahPegawai(Pegawai pegawai) {
    SalonData.pegawaiList.add(pegawai);
    print("✔ Pegawai ${pegawai.nama} berhasil ditambahkan.");
  }

  void tampilkanPegawai() {
    if (SalonData.pegawaiList.isEmpty) {
      print("Belum ada data pegawai.");
      return;
    }

    for (var p in SalonData.pegawaiList) {
      p.tampilkanInfo();
    }
  }

  void hapusPegawai(String id) {
    int before = SalonData.pegawaiList.length;
    SalonData.pegawaiList.removeWhere((p) => p.idPegawai == id);

    if (SalonData.pegawaiList.length < before) {
      print("✔ Pegawai berhasil dihapus.");
    } else {
      print("❌ Pegawai tidak ditemukan.");
    }
  }

  // LOGIN
  Pegawai? login(String id) {
    try {
      return SalonData.pegawaiList.firstWhere((p) => p.idPegawai == id);
    } catch (_) {
      return null;
    }
  }
}