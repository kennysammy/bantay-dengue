import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/utils/validators.dart';

class ForgotPasswordPage extends ConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(controller: controller, decoration: const InputDecoration(labelText: 'Email'), validator: Validators.email),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;
                  await ref.read(authServiceProvider).sendReset(controller.text.trim());
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reset email sent.')));
                  }
                },
                child: const Text('Send reset link'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
