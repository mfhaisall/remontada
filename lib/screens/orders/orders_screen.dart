import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  // Simulasi data record (bisa diganti dari database atau API)
  final List<Map<String, dynamic>> records = const [
    {
      'tanggal': '2025-10-20 08:45',
      'status': 'Penyiraman Otomatis',
      'kelembapan': '35%',
      'volumeAir': '2.5 L'
    },
    {
      'tanggal': '2025-10-19 17:10',
      'status': 'Penyiraman Manual',
      'kelembapan': '42%',
      'volumeAir': '3.0 L'
    },
    {
      'tanggal': '2025-10-19 08:30',
      'status': 'Penyiraman Otomatis',
      'kelembapan': '33%',
      'volumeAir': '2.8 L'
    },
    {
      'tanggal': '2025-10-18 16:45',
      'status': 'Penyiraman Manual',
      'kelembapan': '46%',
      'volumeAir': '3.1 L'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Penyiraman'),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: records.length,
          itemBuilder: (context, index) {
            final record = records[index];
            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: record['status'] == 'Penyiraman Otomatis'
                      ? Colors.blue
                      : Colors.orange,
                  child: Icon(
                    record['status'] == 'Penyiraman Otomatis'
                        ? Icons.autorenew
                        : Icons.touch_app,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  record['status'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tanggal: ${record['tanggal']}'),
                      Text('Kelembapan Tanah: ${record['kelembapan']}'),
                      Text('Volume Air: ${record['volumeAir']}'),
                    ],
                  ),
                ),
                trailing: Icon(
                  Icons.water_drop,
                  color: record['status'] == 'Penyiraman Otomatis'
                      ? Colors.blue
                      : Colors.orange,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
