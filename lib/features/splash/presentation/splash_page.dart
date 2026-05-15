import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/providers/app_providers.dart';
import '../../auth/presentation/login_page.dart';
import '../../home/presentation/home_shell.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    unawaited(_boot());
  }

  Future<void> _boot() async {
    try {
      await Firebase.initializeApp();
      FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: true);
    } catch (_) {
      // Firebase options are expected to be configured via flutterfire.
    }
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    final user = ref.read(authServiceProvider).currentUser;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: user == null ? const LoginPage() : const HomeShell(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🛡️', style: TextStyle(fontSize: 52)),
            const SizedBox(height: 8),
            Text(l10n.t('appTitle'), style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            SizedBox(height: 140, child: Lottie.asset('assets/lottie/mosquito_shield.json')),
            const SizedBox(height: 16),
            Text(l10n.t('tagline')),
          ],
        ),
      ),
    );
  }
}
