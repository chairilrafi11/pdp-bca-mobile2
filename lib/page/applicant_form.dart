import 'package:flutter/material.dart';

class SimpleApplicationForm extends StatefulWidget {
  const SimpleApplicationForm({super.key});

  @override
  State<SimpleApplicationForm> createState() => _SimpleApplicationFormState();
}

class _SimpleApplicationFormState extends State<SimpleApplicationForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaPengajuanController = TextEditingController();
  final TextEditingController _pekerjaanController = TextEditingController();
  final TextEditingController _dpController = TextEditingController();

  String? _jenisKendaraan;
  final List<String> _listJenisKendaraan = ['Motor', 'Mobil', 'Truk'];

  int? _waktuAngsuran;
  final List<int> _listWaktuAngsuran = [12, 24, 36, 48, 60];

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pengajuan Berhasil Disimpan. Silakan cek di Daftar Pengajuan.'), duration: Duration(seconds: 2)));

      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _namaPengajuanController.dispose();
    _pekerjaanController.dispose();
    _dpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Pengajuan Kendaraan'), backgroundColor: Colors.green.shade600, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _namaPengajuanController,
                decoration: const InputDecoration(labelText: 'Nama Pengajuan', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
                validator: (value) => (value == null || value.isEmpty) ? 'Nama pengajuan tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pekerjaanController,
                decoration: const InputDecoration(labelText: 'Pekerjaan', border: OutlineInputBorder(), prefixIcon: Icon(Icons.work)),
                validator: (value) => (value == null || value.isEmpty) ? 'Pekerjaan tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _jenisKendaraan,
                decoration: const InputDecoration(labelText: 'Jenis Kendaraan', border: OutlineInputBorder(), prefixIcon: Icon(Icons.car_rental)),
                hint: const Text('Pilih Jenis Kendaraan'),
                items: _listJenisKendaraan.map((String value) => DropdownMenuItem<String>(value: value, child: Text(value))).toList(),
                onChanged: (String? newValue) => setState(() => _jenisKendaraan = newValue),
                validator: (value) => (value == null) ? 'Jenis kendaraan harus dipilih' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dpController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Uang Muka (DP) (Rp)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.money)),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'DP tidak boleh kosong';
                  if (double.tryParse(value) == null) return 'Masukkan angka yang valid';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _waktuAngsuran,
                decoration: const InputDecoration(labelText: 'Waktu Angsuran (Bulan)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.calendar_today)),
                hint: const Text('Pilih Waktu Angsuran'),
                items: _listWaktuAngsuran.map((int value) => DropdownMenuItem<int>(value: value, child: Text('$value Bulan'))).toList(),
                onChanged: (int? newValue) => setState(() => _waktuAngsuran = newValue),
                validator: (value) => (value == null) ? 'Waktu angsuran harus dipilih' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _submitForm,
                icon: const Icon(Icons.send),
                label: const Text('Kirim Pengajuan', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
