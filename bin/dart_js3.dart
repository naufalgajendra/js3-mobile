void main() {
  List<Map<String, dynamic>> riwayat = [];

  // Simulasi beberapa input
  hitungBMI(170, 65, riwayat);   // valid
  hitungBMI(165, -75, riwayat);  // tidak valid
  hitungBMI(0, 70, riwayat);     // tidak valid
  hitungBMI(180, 85, riwayat);   // valid

  print("\n=== History Awal ===");
  tampilkanRiwayat(riwayat);

  // Hapus 1 riwayat
  hapusHistory(riwayat, 0);

  print("\n=== Setelah Hapus Index 0 ===");
  tampilkanRiwayat(riwayat);

  // Clear semua riwayat
  clearHistory(riwayat);

  print("\n=== Setelah Clear History ===");
  tampilkanRiwayat(riwayat);
}

/// Fungsi khusus untuk menghitung BMI
double bmiCalculation(double tinggiCm, double beratKg) {
  double tinggiM = tinggiCm / 100;
  return beratKg / (tinggiM * tinggiM);
}

void hitungBMI(double tinggiCm, double beratKg, List<Map<String, dynamic>> riwayat) {
  // Validasi input
  if (tinggiCm <= 0 || beratKg <= 0) {
    print("❌ Input tidak valid! Tinggi dan berat harus lebih dari 0.");
    return;
  }

  if (tinggiCm < 50 || tinggiCm > 300) {
    print("❌ Input tinggi tidak masuk akal: $tinggiCm cm");
    return;
  }

  if (beratKg < 10 || beratKg > 500) {
    print("❌ Input berat tidak masuk akal: $beratKg kg");
    return;
  }

  // Hitung BMI
  double bmi = bmiCalculation(tinggiCm, beratKg);

  // Tentukan kategori
  String kategori;
  if (bmi < 18.5) {
    kategori = "Kurus";
  } else if (bmi < 25) {
    kategori = "Normal";
  } else if (bmi < 30) {
    kategori = "Gemuk";
  } else {
    kategori = "Obesitas";
  }

  // Simpan hasil ke history
  tambahHistory(riwayat, tinggiCm, beratKg, bmi, kategori);
}

/// Tambah data ke history
void tambahHistory(List<Map<String, dynamic>> riwayat,
    double tinggi, double berat, double bmi, String kategori) {
  riwayat.add({
    'tinggi': tinggi,
    'berat': berat,
    'bmi': bmi,
    'kategori': kategori,
  });
}

/// Hapus 1 data history berdasarkan index
void hapusHistory(List<Map<String, dynamic>> riwayat, int index) {
  if (index < 0 || index >= riwayat.length) {
    print("⚠️ Index tidak valid!");
    return;
  }
  riwayat.removeAt(index);
  print("✅ History pada index $index berhasil dihapus.");
}

/// Clear seluruh history
void clearHistory(List<Map<String, dynamic>> riwayat) {
  riwayat.clear();
  print("🗑️ Semua history telah dihapus.");
}

/// Tampilkan seluruh history
void tampilkanRiwayat(List<Map<String, dynamic>> riwayat) {
  if (riwayat.isEmpty) {
    print("Riwayat masih kosong.");
    return;
  }

  for (int i = 0; i < riwayat.length; i++) {
    var data = riwayat[i];
    print(
      "[$i] Tinggi: ${data['tinggi']} cm, Berat: ${data['berat']} kg, "
      "BMI: ${data['bmi'].toStringAsFixed(2)}, Kategori: ${data['kategori']}",
    );
  }
}
