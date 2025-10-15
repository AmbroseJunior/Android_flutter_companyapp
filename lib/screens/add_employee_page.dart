import 'package:flutter/material.dart';
import '../models/employee.dart';

class AddEmployeePage extends StatefulWidget {
  const AddEmployeePage({super.key});

  @override
  State<AddEmployeePage> createState() => _AddEmployeePageState();
}

class _AddEmployeePageState extends State<AddEmployeePage> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _positionCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  bool _emailErrorVisible = false;

  bool _isEmailValid(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  void _save() {
    if (!_isEmailValid(_emailCtrl.text)) {
      setState(() => _emailErrorVisible = true);
      return;
    }

    final emp = Employee(
      firstName: _firstNameCtrl.text,
      lastName: _lastNameCtrl.text,
      position: _positionCtrl.text,
      email: _emailCtrl.text,
    );

    Navigator.pop(context, emp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Employee')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                key: const Key('firstNameField'),
                controller: _firstNameCtrl,
                decoration: const InputDecoration(labelText: 'Ime'),
              ),
              TextFormField(
                key: const Key('lastNameField'),
                controller: _lastNameCtrl,
                decoration: const InputDecoration(labelText: 'Priimek'),
              ),
              TextFormField(
                key: const Key('positionField'),
                controller: _positionCtrl,
                decoration: const InputDecoration(labelText: 'Delovno mesto'),
              ),
              TextFormField(
                key: const Key('emailField'),
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              if (_emailErrorVisible)
                const Text(
                  'Neveljaven email!',
                  key: Key('emailError'),
                  style: TextStyle(color: Colors.red),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                key: const Key('saveEmployee'),
                onPressed: _save,
                child: const Text('Shrani'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
