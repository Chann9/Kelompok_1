class Treatment {
  String id;
  String nama;
  int durasi;
  int harga;
  String produkUtama;

  Treatment(this.id, this.nama, this.durasi, this.harga, this.produkUtama);

  void tampilkanInfo() {
    print("$nama | Rp$harga");
  }
}