import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/app_user.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/validators.dart';
import '../../home/presentation/home_shell.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _age = TextEditingController();
  final _gender = TextEditingController();
  final _barangay = TextEditingController();
  final _municipality = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      final cred = await ref.read(authServiceProvider).registerWithEmail(_email.text.trim(), _password.text);
      final user = AppUser(
        id: cred.user!.uid,
        fullName: _fullName.text.trim(),
        age: int.tryParse(_age.text.trim()) ?? 0,
        gender: _gender.text.trim(),
        barangay: _barangay.text.trim(),
        municipality: _municipality.text.trim(),
        email: _email.text.trim(),
      );
      await ref.read(firestoreServiceProvider).saveUser(user);
      await ref.read(notificationServiceProvider).subscribeToAreaTopics(
            barangay: user.barangay,
            municipality: user.municipality,
          );
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const HomeShell()), (_) => false);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _input(_fullName, 'Full Name'),
                _input(_age, 'Age', keyboardType: TextInputType.number),
                _input(_gender, 'Gender'),
                _input(_barangay, 'Barangay'),
                _input(_municipality, 'Municipality'),
                TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email'), validator: Validators.email),
                TextFormField(
                  controller: _password,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (v) => Validators.minLength(v, 6, 'Password'),
                ),
                const SizedBox(height: 16),
                FilledButton(onPressed: _submit, child: const Text('Create account')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _input(TextEditingController c, String label, {TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        keyboardType: keyboardType,
        decoration: InputDecoration(labelText: label),
        validator: (v) => Validators.requiredField(v, label),
      ),
    );
  }
}
