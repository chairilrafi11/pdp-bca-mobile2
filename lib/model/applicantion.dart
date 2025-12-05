class Application {
  final String namaPengajuan;
  final String pekerjaan;
  final String jenisKendaraan;
  final double dp;
  final int waktuAngsuran;
  bool isApproved;

  Application({required this.namaPengajuan, required this.pekerjaan, required this.jenisKendaraan, required this.dp, required this.waktuAngsuran, this.isApproved = false});
}
