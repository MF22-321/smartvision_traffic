import 'package:flutter/material.dart';
import 'package:flutter_dashboard/data/models/violation_model.dart';

class ViolationTable extends StatelessWidget {
  final List<ViolationModel> violations;

  const ViolationTable({super.key, required this.violations});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: const [
            DataColumn(label: Text('Plate')),
            DataColumn(label: Text('Vehicle')),
            DataColumn(label: Text('Violation')),
            DataColumn(label: Text('Location')),
            DataColumn(label: Text('Duration')),
            DataColumn(label: Text('Status')),
          ],
          rows: violations.map((item) {
            return DataRow(
              cells: [
                DataCell(Text(item.plateNumber ?? 'UNKNOWN_PLATE')),
                DataCell(Text(item.vehicleType)),
                DataCell(Text(item.violationType)),
                DataCell(Text(item.locationName)),
                DataCell(Text('${item.durationSeconds}s')),
                DataCell(Text(item.status)),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
