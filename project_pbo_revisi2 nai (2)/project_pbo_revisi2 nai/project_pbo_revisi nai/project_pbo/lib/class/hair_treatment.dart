import 'treatment.dart';

class HairTreatment extends Treatment {
  String jenisRambut;

  HairTreatment(
    String id,
    String nama,
    int durasi,
    int harga,
    String produkUtama,
    this.jenisRambut,
  ) : super(id, nama, durasi, harga, produkUtama);

  @override
  void tampilkanInfo() {
    print("$nama | Rambut: $jenisRambut | Produk: $produkUtama | Rp$harga");
  }
}