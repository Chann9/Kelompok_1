class Person {
  String nama;
  String email;
  String alamat;
  String nomorTelepon;

  Person(this.nama, this.email, this.alamat, this.nomorTelepon);

  void tampilkanInfo() {
    print("Nama : $nama");
    print("Email: $email");
  }
}