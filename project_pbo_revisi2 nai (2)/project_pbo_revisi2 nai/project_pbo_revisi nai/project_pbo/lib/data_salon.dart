import 'package:project_pbo/class/pelanggan.dart';
import 'package:project_pbo/class/pegawai.dart';
import 'package:project_pbo/class/treatment.dart';
import 'package:project_pbo/class/hair_treatment.dart';
import 'package:project_pbo/class/body_treatment.dart';
import 'package:project_pbo/class/transaksi.dart';

class SalonData {

  // LIST PELANGGAN
  static List<Pelanggan> pelangganList = [
    Pelanggan("1A24001", "nama01", "123", "nama", "a@mail.com", "Jakarta", "0812345671"),
    Pelanggan("1B24002", "nama02", "234", "Nisa", "b@mail.com", "Bandung", "0812345672"),
  ];

  // LIST PEGAWAI
 static List<Pegawai> pegawaiList = [
  Pegawai("P001", "Rina", "c@salon.com", "Depok", "0812000001", "Hair Stylist"),
  Pegawai("P002", "Siska", "d@salon.com", "Jakarta", "0812000002", "Beautician"),
];


  // LIST TREATMENT
  static List<Treatment> treatmentList = [
    HairTreatment("T001", "Hair Spa Aloe Vera", 60, 150000, "Kering", "Aloe Vera"),
    HairTreatment("T002", "Hair Keratin", 90, 250000, "Normal", "Keratin"),
    BodyTreatment("T101", "Body Scrub", 60, 200000, "Scrub varian", false),
    BodyTreatment( "T102", "Full Body Massage", 45, 180000, "Body cream, minyak", true),
  ];

  // LIST TRANSAKSI (kosong dulu)
  static List<Transaksi> transaksiList = [];

  // SET KATEGORI (materi Set)
  static Set<String> kategoriTreatment = {
    "Hair Treatment",
    "Body Treatment",
  };

  // Map<idPelanggan, List<Transaksi>>
  static Map<String, List<Transaksi>> riwayatTransaksi = {};
}