import 'package:flutter/material.dart';
import '../models/employee.dart';

class EmployeeDetailPage extends StatelessWidget {
  final Employee employee;

  const EmployeeDetailPage({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('pageDetail'),
      appBar: AppBar(title: const Text('Podrobnosti')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${employee.firstName} ${employee.lastName}',
              key: const Key('detailName'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(employee.position, key: const Key('detailPosition')),
            Text(employee.email, key: const Key('detailEmail')),
          ],
        ),
      ),
    );
  }
}
