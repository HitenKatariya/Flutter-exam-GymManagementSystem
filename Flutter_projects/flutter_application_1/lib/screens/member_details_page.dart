import 'package:flutter/material.dart';
import '../models/member.dart';
import '../db/database_helper.dart';

class MemberDetailsPage extends StatefulWidget {
  final Member member;
  const MemberDetailsPage({super.key, required this.member});

  @override
  State<MemberDetailsPage> createState() => _MemberDetailsPageState();
}

class _MemberDetailsPageState extends State<MemberDetailsPage> {
  late Member m;

  @override
  void initState() {
    super.initState();
    m = widget.member;
  }

  Future<void> _togglePayment() async {
    m.paymentStatus = m.paymentStatus == 'Paid' ? 'Due' : 'Paid';
    if (m.paymentStatus == 'Paid') {
      final hist = DateTime.now().toIso8601String();
      m.paymentHistory =
          m.paymentHistory.isEmpty ? hist : '${m.paymentHistory},$hist';
    }
    await DatabaseHelper.instance.updateMember(m);
    setState(() {});
  }

  Future<void> _incrementAttendance() async {
    m.attendance += 1;
    await DatabaseHelper.instance.updateMember(m);
    setState(() {});
  }

  Future<void> _delete() async {
    if (m.id != null) await DatabaseHelper.instance.deleteMember(m.id!);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(m.name), actions: [
        IconButton(onPressed: _delete, icon: const Icon(Icons.delete))
      ]),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Phone: ${m.phone}'),
          const SizedBox(height: 8),
          Text('Email: ${m.email}'),
          const SizedBox(height: 8),
          Text('Plan: ${m.membershipPlan}'),
          const SizedBox(height: 8),
          Text('Fees Due Date: ${m.feesDueDate}'),
          const SizedBox(height: 8),
          Text('Payment Status: ${m.paymentStatus}'),
          const SizedBox(height: 8),
          Text(
              'Payment History: ${m.paymentHistory.isEmpty ? 'None' : m.paymentHistory}'),
          const SizedBox(height: 8),
          Text('Attendance: ${m.attendance}'),
          const SizedBox(height: 16),
          Row(children: [
            ElevatedButton(
                onPressed: _togglePayment, child: const Text('Toggle Payment')),
            const SizedBox(width: 12),
            ElevatedButton(
                onPressed: _incrementAttendance,
                child: const Text('Mark Visit')),
          ])
        ]),
      ),
    );
  }
}
