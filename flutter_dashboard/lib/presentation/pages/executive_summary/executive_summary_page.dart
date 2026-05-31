import 'package:flutter/material.dart';
import 'package:flutter_dashboard/presentation/widgets/shell_page.dart';
import 'package:flutter_dashboard/presentation/widgets/stat_card.dart';

class ExecutiveSummaryPage extends StatelessWidget {
  const ExecutiveSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ShellPage(
      title: 'Executive Summary',
      actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.download_outlined), tooltip: 'Download'),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(width: 230, child: StatCard(label: 'Total today', value: '39', icon: Icons.warning_amber, color: Colors.redAccent)),
              SizedBox(width: 230, child: StatCard(label: 'Top type', value: 'Parking', icon: Icons.local_parking, color: Colors.orangeAccent)),
              SizedBox(width: 230, child: StatCard(label: 'Top hotspot', value: 'Pasar', icon: Icons.location_on, color: Colors.cyanAccent)),
              SizedBox(width: 230, child: StatCard(label: 'Peak hour', value: '17:00', icon: Icons.schedule, color: Colors.greenAccent)),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Recommended Action', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  SizedBox(height: 8),
                  Text('Increase ETLE enforcement and scheduled patrol around Pasar Minggu.'),
                  Divider(height: 30),
                  Text('Generated Report', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  SizedBox(height: 8),
                  Text(
                    'Hari ini SmartVision Traffic AI mendeteksi peningkatan pelanggaran parkir liar di Pasar Minggu, disusul pelanggaran jalur busway di Dukuh Atas. Jam puncak pelanggaran berada pada 17:00-18:00 sehingga rekomendasi utama adalah penempatan petugas pada jam sibuk dan pemasangan kamera ETLE tambahan di hotspot berisiko tinggi.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
