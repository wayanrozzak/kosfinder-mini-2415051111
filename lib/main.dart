import 'package:flutter/material.dart';

void main() => runApp(const KosFinderMini());

/// Model data sederhana untuk satu unit kos.
class Kos {
  const Kos(this.nama, this.lokasi, this.harga);

  final String nama;
  final String lokasi;
  final int harga;
}

/// Root widget aplikasi KosFinder Mini dengan tema Material 3.
class KosFinderMini extends StatelessWidget {
  const KosFinderMini({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KosFinder Mini',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const KosListPage(),
    );
  }
}

/// Halaman utama daftar kos dengan fitur pencarian dan favorit lokal.
class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  static const List<Kos> _daftarKos = [
    Kos('Kos Melati', 'Singaraja', 750000),
    Kos('Kos Kenanga', 'Sukasada', 650000),
    Kos('Kos Cempaka', 'Singaraja', 850000),
    Kos('Kos Anggrek', 'Buleleng', 700000),
    Kos('Kos Mawar', 'Singaraja', 950000),
    Kos('Kos Teratai', 'Sukasada', 600000),
  ];

  String _pencarian = '';
  final Set<String> _favorit = {};

  String _formatRupiah(int nominal) {
    final formatted = nominal.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );
    return 'Rp$formatted/bulan';
  }

  void _toggleFavorit(String namaKos) {
    setState(() {
      if (_favorit.contains(namaKos)) {
        _favorit.remove(namaKos);
      } else {
        _favorit.add(namaKos);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final query = _pencarian.trim().toLowerCase();
    final hasil = _daftarKos
        .where((kos) => kos.nama.toLowerCase().contains(query))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('KosFinder Mini'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Cari nama kos',
                    hintText: 'Contoh: Melati',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (teks) => setState(() => _pencarian = teks),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: hasil.isEmpty
                      ? const Center(child: Text('Kos tidak ditemukan'))
                      : ListView.builder(
                          itemCount: hasil.length,
                          itemBuilder: (context, index) {
                            final kos = hasil[index];
                            final disukai = _favorit.contains(kos.nama);
                            return Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                leading: const CircleAvatar(
                                  child: Icon(Icons.home_work_outlined),
                                ),
                                title: Text(
                                  kos.nama,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: Text(
                                  '${kos.lokasi} • ${_formatRupiah(kos.harga)}',
                                ),
                                trailing: IconButton(
                                  tooltip: disukai
                                      ? 'Hapus favorit'
                                      : 'Tambah favorit',
                                  icon: Icon(
                                    disukai
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: disukai ? Colors.red : null,
                                  ),
                                  onPressed: () => _toggleFavorit(kos.nama),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
