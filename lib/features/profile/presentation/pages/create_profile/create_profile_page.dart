import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/common_widgets/async_value_widget.dart';
import 'package:kochi/common_widgets/button_widget.dart';
import 'create_profile_controller.dart';

class CreateProfilePage extends ConsumerStatefulWidget {
  const CreateProfilePage({Key? key}) : super(key: key);

  @override
  ConsumerState<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends ConsumerState<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final controller = ref.read(createProfileControllerProvider.notifier);
      await controller.submit(
        name: _nameController.text.trim(),
        bio: _bioController.text.trim(),
        phone: _phoneController.text.trim(),
      );
      if (mounted) {
        context.goNamed('home');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createProfileControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Create Your Profile')),
      body: AsyncValueWidget(
        value: state,
        data: (_) => Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Name is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bioController,
                decoration: const InputDecoration(labelText: 'Bio'),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 32),
              ButtonWidget(
                onPress: _submit,
                title: 'Save Profile',
                icon: Icons.save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
