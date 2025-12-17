import 'pelanggan.dart';
import 'pegawai.dart';
import 'treatment.dart';

class Transaksi {
  final String idTransaksi;
  final Pelanggan pelanggan;
  Pegawai pegawai;
  Treatment treatment;
  final DateTime tanggal;
  int totalBayar;
  bool isPaid = false;

  Transaksi({
    required this.idTransaksi,
    required this.pelanggan,
    required this.pegawai,
    required this.treatment,
    required this.tanggal,
    required this.totalBayar,
  });

  void bayar(double nominal) {
    if (isPaid) {
      print("Transaksi sudah dibayar sebelumnya.");
      return;
    }

    if (nominal < totalBayar) {
      print("Pembayaran gagal! Uang tidak cukup.");
      return;
    }

    double kembalian = nominal - totalBayar;
    isPaid = true;
    pelanggan.tambahPoin(5);

    print("\n=== Pembayaran Berhasil ===");
    print("Total Bayar : Rp$totalBayar");
    print("Dibayar     : Rp$nominal");
    print("Kembalian   : Rp$kembalian");
    print("Poin +5 untuk ${pelanggan.nama}");
    print("===========================\n");
  }

  void tampilkanDetail() {
    print("\n=== Detail Transaksi ===");
    print("ID Transaksi : $idTransaksi");
    print("Tanggal      : $tanggal");
    print("Pelanggan    : ${pelanggan.nama}");
    print("Pegawai      : ${pegawai.nama} (${pegawai.divisi})");
    print("Treatment    : ${treatment.nama}");
    print("Total Bayar  : Rp$totalBayar");
    print("Status       : ${isPaid ? 'Sudah Dibayar' : 'Belum Dibayar'}");
    print("=========================\n");
  }
}