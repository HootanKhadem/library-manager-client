import 'package:flutter/material.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/models/member.dart';
import 'package:provider/provider.dart';

class MembersPage extends StatefulWidget {
  const MembersPage({super.key});

  @override
  State<MembersPage> createState() => _MembersPageState();
}

class _MembersPageState extends State<MembersPage> {
  final _nameCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<LibraryController>();
    final members = controller.members;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Add a Member', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    TextFormField(
                      key: const Key('memberNameField'),
                      controller: _nameCtrl,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter a name' : null,
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        key: const Key('addMemberButton'),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            await controller.addMember(_nameCtrl.text);
                            _nameCtrl.clear();
                          }
                        },
                        icon: const Icon(Icons.person_add_alt),
                        label: const Text('Add'),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Card(
              child: ListView.separated(
                key: const Key('membersList'),
                itemCount: members.length,
                itemBuilder: (context, i) => _MemberTile(member: members[i]),
                separatorBuilder: (_, __) => const Divider(height: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  final Member member;
  const _MemberTile({required this.member});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LibraryController>();
    return ListTile(
      title: Text(member.name),
      trailing: IconButton(
        key: Key('deleteMember_${member.id}'),
        icon: const Icon(Icons.delete_outline),
        onPressed: () => controller.removeMember(member.id),
        tooltip: 'Delete Member',
      ),
    );
  }
}
