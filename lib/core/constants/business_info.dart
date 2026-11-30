class BusinessInfo {
  BusinessInfo._();

  static const name = "Doublin Billiard";
  static const address = "Ngabang";
  static const outletCode = "1";

  /// Kolom harga yang tampil di Pengaturan Harga, berurutan Harga 1, 2, 3.
  /// Jumlah label = jumlah kolom yang tampil (1 label = hanya Harga 1).
  /// Contoh 3 kolom: ["Harga VIP", "Harga Reguler", "Harga PS"].
  static const priceTierLabels = ["Harga 1"];
}
