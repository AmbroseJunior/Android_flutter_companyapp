import 'package:flutter/material.dart';
import '../models/employee.dart';
import 'add_employee_page.dart';
import 'employee_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Employee> _employees = [];

  void _addEmployee(Employee emp) {
    setState(() {
      _employees.add(emp);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seznam zaposlenih')),
      body: ListView.builder(
        key: const Key('employeesList'),
        itemCount: _employees.length,
        itemBuilder: (context, index) {
          final emp = _employees[index];
          return ListTile(
            key: Key('employee-$index'),
            title: Text('${emp.firstName} ${emp.lastName}'),
            subtitle: Text(emp.position),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EmployeeDetailPage(employee: emp),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('fabAdd'),
        child: const Icon(Icons.add),
        onPressed: () async {
          final newEmp = await Navigator.push<Employee>(
            context,
            MaterialPageRoute(builder: (_) => const AddEmployeePage()),
          );
          if (newEmp != null) _addEmployee(newEmp);
        },
      ),
    );
  }
}
