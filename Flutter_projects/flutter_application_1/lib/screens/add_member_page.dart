import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/member.dart';

class AddMemberPage extends StatefulWidget {
  const AddMemberPage({super.key});

  @override
  State<AddMemberPage> createState() => _AddMemberPageState();
}

class _AddMemberPageState extends State<AddMemberPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  String _plan = 'Monthly';
  String _dueDate = '';
  bool _isLoading = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    print('Save button clicked');
    if (_isLoading) return; // Prevent multiple clicks

    setState(() => _isLoading = true);

    if (!_formKey.currentState!.validate()) {
      print('Form validation failed');
      setState(() => _isLoading = false);
      return;
    }

    print('Creating member with name: ${_name.text.trim()}');
    final member = Member(
      name: _name.text.trim(),
      phone: _phone.text.trim(),
      email: _email.text.trim(),
      membershipPlan: _plan,
      feesDueDate:
          _dueDate.isEmpty ? DateTime.now().toIso8601String() : _dueDate,
      paymentStatus: 'Due',
    );

    try {
      await DatabaseHelper.instance.insertMember(member);
      print('Member inserted successfully');
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      print('Error inserting member: $e');
      setState(() => _isLoading = false);
      // Show error to user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving member: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Member')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) => v == null || v.isEmpty ? 'Enter name' : null,
              ),
              TextFormField(
                controller: _phone,
                decoration: const InputDecoration(labelText: 'Phone'),
                validator: (v) => v == null || v.isEmpty ? 'Enter phone' : null,
              ),
              TextFormField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) => v == null || v.isEmpty ? 'Enter email' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _plan,
                items: const [
                  DropdownMenuItem(value: 'Monthly', child: Text('Monthly')),
                  DropdownMenuItem(value: 'Yearly', child: Text('Yearly'))
                ],
                onChanged: (v) => setState(() => _plan = v ?? 'Monthly'),
                decoration: const InputDecoration(labelText: 'Plan'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(
                    labelText: 'Fees Due Date (YYYY-MM-DD)'),
                onChanged: (v) => _dueDate = v,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _save,
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
