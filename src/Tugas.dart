void main() {
  List<Map<String, dynamic>> daftar_karyawan = [
    {
      "nama": "Adea",
      "jam_kerja_seminggu": 40,
      "upah": 60000.0,
      "status": true
    },
    {
      "nama": "Vicka",
      "jam_kerja_seminggu": 48,
      "upah": 50000.0,
      "status": false
    },
  ];

  for (var karyawan in daftar_karyawan) {
    String nama = karyawan["nama"];
    int jamKerja = karyawan["jam_kerja_seminggu"];
    double upah = karyawan["upah"];
    bool status = karyawan["status"];

    double gajiKotor = jamKerja * upah;
    double pajak = status ? 0.10 * gajiKotor : 0.05 * gajiKotor;
    double gajiBersih = gajiKotor - pajak;

    print("""
====== Slip Gaji Karyawan ======
Nama Karyawan : $nama
Gaji Kotor    : Rp $gajiKotor
Pajak         : Rp $pajak
Gaji Bersih   : Rp $gajiBersih
""");
  }
}