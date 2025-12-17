import 'person.dart';

class Pelanggan extends Person {
  String idPelanggan;
  String username;
  String password;
  int poin;

  Pelanggan(
      this.idPelanggan,
      this.username,
      this.password,
      String nama,
      String email,
      String alamat,
      String nomorTelepon,
      {this.poin = 0})
      : super(nama, email, alamat, nomorTelepon);

  void tambahPoin(int nilai) {
    poin += nilai;
  }

  @override
  void tampilkanInfo() {
    print("Pelanggan : $nama");
    print("ID        : $idPelanggan");
    print("Poin      : $poin");
  }
}