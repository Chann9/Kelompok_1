import 'treatment.dart';

class BodyTreatment extends Treatment {
  bool includesMassage;

  BodyTreatment(
    String id,
    String nama,
    int durasi,
    int harga,
    String produkUtama,
    this.includesMassage,
) : super(id, nama, durasi, harga, produkUtama);

  @override
  void tampilkanInfo() {
    print("$nama | Massage: ${includesMassage ? 'Ya' : 'Tidak'} | Rp$harga");
  }
}