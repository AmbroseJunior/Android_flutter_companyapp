import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/employee.dart';
import 'add_employee_page.dart';
import 'employee_details_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Employee>('employeesBox');

    return Scaffold(
      appBar: AppBar(title: const Text('Employee List')),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<Employee> box, _) {
          if (box.isEmpty) {
            return const Center(child: Text('No employees found.'));
          }
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final emp = box.getAt(index);
              return ListTile(
                title: Text('${emp?.firstName} ${emp?.lastName}'),
                subtitle: Text(emp?.position ?? ''),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) =>
                        EmployeeDetailPage(employee: emp!, index: index),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEmployeePage()),
          );
        },
      ),
    );
  }
}
