import 'package:flutter/material.dart';
import '../models/employee.dart';

class EmployeeDetailPage extends StatefulWidget {
  final Employee employee;
  final int index;

  const EmployeeDetailPage({
    super.key,
    required this.employee,
    required this.index,
  });

  @override
  State<EmployeeDetailPage> createState() => _EmployeeDetailPageState();
}

class _EmployeeDetailPageState extends State<EmployeeDetailPage> {
  late TextEditingController _firstCtrl;
  late TextEditingController _lastCtrl;
  late TextEditingController _positionCtrl;
  late TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _firstCtrl = TextEditingController(text: widget.employee.firstName);
    _lastCtrl = TextEditingController(text: widget.employee.lastName);
    _positionCtrl = TextEditingController(text: widget.employee.position);
    _emailCtrl = TextEditingController(text: widget.employee.email);
  }

  void _updateEmployee() {
    widget.employee
      ..firstName = _firstCtrl.text
      ..lastName = _lastCtrl.text
      ..position = _positionCtrl.text
      ..email = _emailCtrl.text;
    widget.employee.save();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Employee updated successfully!')),
    );

    Navigator.pop(context);
  }

  void _deleteEmployee() {
    widget.employee.delete();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Employee deleted.')));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Employee Details'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _firstCtrl,
            decoration: const InputDecoration(labelText: 'First Name'),
          ),
          TextField(
            controller: _lastCtrl,
            decoration: const InputDecoration(labelText: 'Last Name'),
          ),
          TextField(
            controller: _positionCtrl,
            decoration: const InputDecoration(labelText: 'Position'),
          ),
          TextField(
            controller: _emailCtrl,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: _updateEmployee, child: const Text('Save')),
        TextButton(onPressed: _deleteEmployee, child: const Text('Delete')),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
