import 'person.dart';

class Pegawai extends Person {
  final String idPegawai;
  String divisi;

  Pegawai(
    this.idPegawai,
    String nama,
    String email,
    String alamat,
    String nomorTelepon,
    this.divisi,
  ) : super(nama, email, alamat, nomorTelepon);

  void ubahDivisi(String baru) {
    divisi = baru;
  }

  @override
  void tampilkanInfo() {
    print("Pegawai : $nama");
    print("ID      : $idPegawai");
    print("Divisi  : $divisi");
  }
}