import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/member.dart';
import 'add_member_page.dart';
import 'member_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Member> members = [];

  @override
  void initState() {
    super.initState();
    _loadMembers();
  }

  Future<void> _loadMembers() async {
    final list = await DatabaseHelper.instance.getMembers();
    setState(() => members = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gym Members')),
      body: RefreshIndicator(
        onRefresh: _loadMembers,
        child: members.isEmpty
            ? ListView(
                children: const [
                  SizedBox(height: 200),
                  Center(child: Text('No members yet'))
                ],
              )
            : ListView.builder(
                itemCount: members.length,
                itemBuilder: (context, i) {
                  final m = members[i];
                  return ListTile(
                    title: Text(m.name),
                    subtitle: Text('${m.membershipPlan} · ${m.paymentStatus}'),
                    trailing: Text('Visits: ${m.attendance}'),
                    onTap: () async {
                      await Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => MemberDetailsPage(member: m)));
                      _loadMembers();
                    },
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.person_add),
        onPressed: () async {
          await Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const AddMemberPage()));
          _loadMembers();
        },
      ),
    );
  }
}
