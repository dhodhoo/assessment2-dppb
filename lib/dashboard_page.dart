import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  final String namaPetugas;

  const DashboardPage({super.key, required this.namaPetugas});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _currentIndex == 0 ? Text('Bandung EcoBank') : Text('Dashboard'),
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.payments), label: 'Tarif'),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on_sharp),
            label: 'Setoran',
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return BerandaPage(namaPetugas: widget.namaPetugas);
      case 1:
        return TarifPage();
      case 2:
        return SetoranPage();
      default:
        return BerandaPage(namaPetugas: widget.namaPetugas);
    }
  }
}

class BerandaPage extends StatefulWidget {
  final String namaPetugas;

  const BerandaPage({super.key, required this.namaPetugas});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  bool _unitBuka = true;
  final int _jumlahKategori = 5;
  final int _totalTransaksi = 128;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Selamat datang, ${widget.namaPetugas}',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 16),
        _buildBanner(),
        SizedBox(height: 16),
        Text(
          'Bank Sampah Kota Bandung adalah program pengelolaan sampah yang melayani pemilahan, penimbangan, dan penyetoran sampah anorganik. '
          'Setiap setorannya dikonversi menjadi tabungan nasabah sesuai tarif per kategori sampah. ',
          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          textAlign: TextAlign.justify,
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                icon: Icons.category,
                label: 'Kategori Sampah',
                value: '$_jumlahKategori',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                icon: Icons.receipt_long,
                label: 'Total Transaksi',
                value: '$_totalTransaksi',
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        _buildProfilPetugas(),
        SizedBox(height: 16),
        SwitchListTile(
          title: Text('Status Loket'),
          subtitle: Text(_unitBuka ? 'Unit Buka' : 'Unit Tutup'),
          value: _unitBuka,
          onChanged: (value) {
            setState(() {
              _unitBuka = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 28, color: Colors.green.shade700),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilPetugas() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.green.shade100,
              child: Icon(Icons.person, size: 30, color: Colors.green.shade800),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.namaPetugas,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'ID: 707012500059',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Unit Bank Sampah Kota Bandung',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green.shade600, Colors.green.shade800],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            'Bank Sampah Kota Bandung',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _unitBuka ? Colors.white : Colors.grey.shade800,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _unitBuka ? 'Unit Buka' : 'Unit Tutup',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: _unitBuka ? Colors.green.shade800 : Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TarifPage extends StatelessWidget {
  TarifPage({super.key});

  final List<Map<String, String>> daftarTarif = [
    {
      'jenis': 'Botol Plastik PET',
      'harga': 'Rp4.000/kg',
      'kategori': 'Plastik',
    },
    {'jenis': 'Kardus Bekas', 'harga': 'Rp2.500/kg', 'kategori': 'Kertas'},
    {'jenis': 'Botol Kaca', 'harga': 'Rp10.000/kg', 'kategori': 'Kaca'},
    {'jenis': 'Perabotan Kayu', 'harga': 'Rp7.000/kg', 'kategori': 'Kayu'},
    {'jenis': 'Kabel', 'harga': 'Rp8.000/kg', 'kategori': 'Tembaga'},
  ];

  IconData _iconFor(String kategori) {
    switch (kategori) {
      case 'Plastik':
        return Icons.recycling;
      case 'Kertas':
        return Icons.description;
      case 'Kaca':
        return Icons.wine_bar;
      case 'Kayu':
        return Icons.chair;
      case 'Tembaga':
        return Icons.electrical_services;
      default:
        return Icons.delete_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemCount: daftarTarif.length,
      separatorBuilder: (context, index) => Divider(),
      itemBuilder: (context, index) {
        final tarif = daftarTarif[index];
        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green.shade50,
              child: Icon(
                _iconFor(tarif['kategori'] ?? ''),
                color: Colors.green.shade800,
              ),
            ),
            title: Text(
              tarif['jenis'] ?? '',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(tarif['kategori'] ?? ''),
            trailing: Text(
              tarif['harga'] ?? '',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.green.shade800,
              ),
            ),
          ),
        );
      },
    );
  }
}

class SetoranPage extends StatefulWidget {
  const SetoranPage({super.key});

  @override
  State<SetoranPage> createState() => _SetoranPageState();
}

class _SetoranPageState extends State<SetoranPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _beratController = TextEditingController();

  String _jenisTerpilih = '';

  final List<String> _jenisSampah = [
    'Botol Plastik PET',
    'Kardus Bekas',
    'Botol Kaca',
    'Perabotan Kayu',
    'Kabel',
  ];

  final List<Map<String, String>> _daftarSetoran = [
    {'warga': 'Ibu Ratna', 'jenis': 'Botol Plastik PET', 'berat': '3.5'},
    {'warga': 'Pak Dedi', 'jenis': 'Kardus Bekas', 'berat': '5.0'},
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _beratController.dispose();
    super.dispose();
  }

  void _pilihJenisSampah() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: _jenisSampah.length,
            separatorBuilder: (context, index) => Divider(height: 1),
            itemBuilder: (context, index) {
              final jenis = _jenisSampah[index];
              return ListTile(
                leading: Icon(Icons.recycling, color: Colors.green.shade800),
                title: Text(jenis),
                onTap: () {
                  setState(() {
                    _jenisTerpilih = jenis;
                  });
                  Navigator.pop(context);
                },
              );
            },
          ),
        );
      },
    );
  }

  void _simpanSetoran() {
    setState(() {
      _daftarSetoran.add({
        'warga': _namaController.text.trim().isEmpty
            ? 'Warga (tanpa nama)'
            : _namaController.text.trim(),
        'jenis': _jenisTerpilih.isEmpty ? 'Botol Plastik PET' : _jenisTerpilih,
        'berat': _beratController.text.trim().isEmpty
            ? '0.0'
            : _beratController.text.trim(),
      });
      _namaController.clear();
      _beratController.clear();
      _jenisTerpilih = '';
    });
  }

  void _konfirmasiHapus(int index) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Hapus Setoran'),
          content: Text(
            'Yakin ingin menghapus setoran atas nama '
            '${_daftarSetoran[index]['warga']}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _daftarSetoran.removeAt(index);
                });
                Navigator.pop(context);
              },
              child: Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Form Tambah Setoran',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: _namaController,
                  decoration: InputDecoration(
                    labelText: 'Nama Warga',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: _beratController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Berat (kg)',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _pilihJenisSampah,
                  icon: Icon(Icons.category),
                  label: Text(
                    _jenisTerpilih.isEmpty
                        ? 'Pilih Jenis Sampah'
                        : 'Jenis: $_jenisTerpilih',
                  ),
                ),
                SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _simpanSetoran,
                  icon: Icon(Icons.save),
                  label: Text('Simpan Setoran'),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Daftar Setoran',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              itemCount: _daftarSetoran.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) {
                final setoran = _daftarSetoran[index];
                return Card(
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade50,
                      child: Icon(Icons.person, color: Colors.green.shade800),
                    ),
                    title: Text(
                      setoran['warga'] ?? '',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${setoran['jenis'] ?? ''} • ${setoran['berat'] ?? ''} kg',
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => _konfirmasiHapus(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
