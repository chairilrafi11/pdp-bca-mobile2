import 'package:flutter/material.dart';
import 'package:pdp_chairil/model/applicantion.dart';

List<Application> submittedApplications = [
  Application(namaPengajuan: 'Budi Santoso', pekerjaan: 'Karyawan Swasta', jenisKendaraan: 'Mobil', dp: 30000000.0, waktuAngsuran: 48, isApproved: true),
  Application(namaPengajuan: 'Citra Dewi', pekerjaan: 'Wiraswasta', jenisKendaraan: 'Motor', dp: 2500000.0, waktuAngsuran: 24, isApproved: false),
  Application(namaPengajuan: 'Ahmad Faisal', pekerjaan: 'Pegawai Negeri', jenisKendaraan: 'Truk', dp: 50000000.0, waktuAngsuran: 60, isApproved: false),
];

class ApplicationListScreen extends StatefulWidget {
  const ApplicationListScreen({super.key});

  @override
  State<ApplicationListScreen> createState() => _ApplicationListScreenState();
}

class _ApplicationListScreenState extends State<ApplicationListScreen> {
  void _toggleApproval(int index) {
    setState(() {
      submittedApplications[index].isApproved = !submittedApplications[index].isApproved;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            submittedApplications[index].isApproved
                ? 'Pengajuan ${submittedApplications[index].namaPengajuan} Berhasil Disetujui.'
                : 'Persetujuan Pengajuan ${submittedApplications[index].namaPengajuan} Dibatalkan.',
          ),
          duration: const Duration(milliseconds: 1500),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Pengajuan Masuk'), backgroundColor: Colors.blue.shade700, foregroundColor: Colors.white),
      body: submittedApplications.isEmpty
          ? const Center(
              child: Text('Belum ada pengajuan yang masuk.', style: TextStyle(fontSize: 18, color: Colors.grey)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: submittedApplications.length,
              itemBuilder: (context, index) {
                final application = submittedApplications[index];

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: application.isApproved ? Colors.green.shade400 : Colors.orange.shade400, width: 1.5),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),

                    title: Text(application.namaPengajuan, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Pekerjaan: ${application.pekerjaan}'),
                          Text('Kendaraan: **${application.jenisKendaraan}**'),
                          Text('DP: **Rp ${application.dp.toStringAsFixed(0)}**'),
                          Text('Angsuran: **${application.waktuAngsuran} Bulan**'),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: application.isApproved ? Colors.green : Colors.orange, borderRadius: BorderRadius.circular(5)),
                            child: Text(
                              application.isApproved ? 'DISETUJUI ✅' : 'MENUNGGU ⏳',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),

                    trailing: ElevatedButton(
                      onPressed: () => _toggleApproval(index),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: application.isApproved ? Colors.red : Colors.green,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        application.isApproved ? 'Batalkan' : 'APPROVE',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
