import 'dart:math';
import 'package:project_pbo/data_salon.dart';
import 'package:project_pbo/class/pelanggan.dart';
import 'package:project_pbo/class/pegawai.dart';
import 'package:project_pbo/class/treatment.dart';
import 'package:project_pbo/class/transaksi.dart';

class TransaksiService {
  
  // Generate ID transaksi
  String _generateId() {
    var random = Random().nextInt(9999).toString().padLeft(4, '0');
    return "TRX$random";
  }

  // CREATE transaksi
  void buatTransaksi({
    required String idPelanggan,
    required String idPegawai,
    required String idTreatment,
  }) {
    
    // Pelanggan
    Pelanggan? pelanggan;
    try {
      pelanggan = SalonData.pelangganList
          .firstWhere((p) => p.idPelanggan == idPelanggan);
    } catch (e) {
      pelanggan = null;
    }

    // Pegawai
    Pegawai? pegawai;
    try {
      pegawai = SalonData.pegawaiList
          .firstWhere((p) => p.idPegawai == idPegawai);
    } catch (e) {
      pegawai = null;
    }

    // Treatment
    Treatment? treatment;
    try {
      treatment = SalonData.treatmentList
          .firstWhere((t) => t.id == idTreatment);
    } catch (e) {
      treatment = null;
    }

    if (pelanggan == null || pegawai == null || treatment == null) {
      print("❌ Transaksi gagal: data tidak ditemukan.");
      return;
    }

    String idTransaksi = _generateId();

    var transaksi = Transaksi(
      idTransaksi: idTransaksi,
      pelanggan: pelanggan,
      pegawai: pegawai,
      treatment: treatment,
      tanggal: DateTime.now(),
      totalBayar: treatment.harga,
    );

    SalonData.transaksiList.add(transaksi);
    print("✔ Transaksi $idTransaksi berhasil dibuat.");
  }

  //tampilkan semua transaksi
  void tampilkanSemuaTransaksi() {
    if (SalonData.transaksiList.isEmpty) {
      print("Belum ada transaksi.");
      return;
    }

    for (var trx in SalonData.transaksiList) {
      trx.tampilkanDetail();
    }
  }

  //cari transaksi
  Transaksi? cariTransaksi(String id) {
    try {
      return SalonData.transaksiList
          .firstWhere((trx) => trx.idTransaksi == id);
    } catch (e) {
      return null;
    }
  }

  // UPDATE transaksi
  void updateTransaksi({
    required String idTransaksi,
    String? idPegawaiBaru,
    String? idTreatmentBaru,
  }) {
    
    var trx = cariTransaksi(idTransaksi);

    if (trx == null) {
      print("Transaksi tidak ditemukan.");
      return;
    }

    if (idPegawaiBaru != null) {
      try {
        var pegawaiBaru = SalonData.pegawaiList
            .firstWhere((p) => p.idPegawai == idPegawaiBaru);
        trx.pegawai = pegawaiBaru;
      } catch (e) {}
    }

    if (idTreatmentBaru != null) {
      try {
        var treatmentBaru = SalonData.treatmentList
            .firstWhere((t) => t.id == idTreatmentBaru);
        trx.treatment = treatmentBaru;
        trx.totalBayar = treatmentBaru.harga;
      } catch (e) {}
    }

    print("Transaksi berhasil diperbarui.");
  }

  // DELETE transaksi
  void hapusTransaksi(String idTransaksi) {
    var before = SalonData.transaksiList.length;

    SalonData.transaksiList
        .removeWhere((trx) => trx.idTransaksi == idTransaksi);

    if (SalonData.transaksiList.length < before) {
      print("Transaksi berhasil dihapus.");
    } else {
      print("Transaksi tidak ditemukan.");
    }
  }
}