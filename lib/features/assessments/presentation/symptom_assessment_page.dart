import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/config/env.dart';
import '../../../core/models/symptom_entry.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/assessment_engine.dart';
import '../../../core/utils/disclaimers.dart';

class SymptomAssessmentPage extends ConsumerStatefulWidget {
  const SymptomAssessmentPage({super.key});

  @override
  ConsumerState<SymptomAssessmentPage> createState() => _SymptomAssessmentPageState();
}

class _SymptomAssessmentPageState extends ConsumerState<SymptomAssessmentPage> {
  static const symptoms = [
    'Fever',
    'Headache',
    'Muscle pain',
    'Joint pain',
    'Skin rashes',
    'Fatigue',
    'Nausea',
    'Pain behind the eyes',
    'Dehydration',
    'Vomiting',
  ];

  static const severeSymptoms = [
    'Difficulty breathing',
    'Severe abdominal pain',
    'Bleeding gums',
    'Blood in vomit',
    'Severe dizziness',
  ];

  final selected = <String>{};
  final selectedSevere = <String>{};
  final tempController = TextEditingController();
  double severity = 3;
  String? resultCode;
  final uploadedPhotos = <String>[];
  String? thermometerImageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Health Symptom Assessment')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.amber.withOpacity(0.2),
            child: const Padding(
              padding: EdgeInsets.all(12),
              child: Text(dengueMedicalDisclaimer),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Symptoms'),
          ...symptoms.map((s) => CheckboxListTile(
                value: selected.contains(s),
                title: Text(s),
                onChanged: (v) => setState(() => v == true ? selected.add(s) : selected.remove(s)),
              )),
          const Divider(),
          const Text('Severe Symptoms'),
          ...severeSymptoms.map((s) => CheckboxListTile(
                value: selectedSevere.contains(s),
                title: Text(s),
                onChanged: (v) => setState(() => v == true ? selectedSevere.add(s) : selectedSevere.remove(s)),
              )),
          TextField(
            controller: tempController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Body temperature (°C)'),
          ),
          const SizedBox(height: 12),
          Text('Severity: ${severity.toStringAsFixed(1)}'),
          Slider(value: severity, min: 0, max: 10, divisions: 10, onChanged: (v) => setState(() => severity = v)),
          Wrap(
            spacing: 8,
            children: [
              OutlinedButton.icon(onPressed: _uploadSymptomPhoto, icon: const Icon(Icons.image), label: const Text('Upload symptom photo')),
              OutlinedButton.icon(onPressed: _uploadThermometer, icon: const Icon(Icons.thermostat), label: const Text('Upload thermometer image')),
            ],
          ),
          FilledButton(onPressed: _evaluate, child: const Text('Evaluate symptoms')),
          if (resultCode != null) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Result: CODE $resultCode\nAI-style explanation: Rule-based simulation from selected symptoms.'),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text('Maps key configured: ${Env.hasMapsKey ? 'Yes' : 'No'}'),
        ],
      ),
    );
  }

  Future<void> _evaluate() async {
    final temp = double.tryParse(tempController.text) ?? 0;
    final code = AssessmentEngine.evaluateSymptomCode(
      severeSymptoms: selectedSevere.toList(),
      symptoms: selected.toList(),
      temperature: temp,
      severity: severity,
    );

    final uid = ref.read(authServiceProvider).currentUser?.uid;
    if (uid != null) {
      await ref.read(firestoreServiceProvider).saveSymptom(
            SymptomEntry(
              id: '',
              userId: uid,
              symptoms: selected.toList(),
              severeSymptoms: selectedSevere.toList(),
              temperature: temp,
              severity: severity,
              code: code,
              createdAt: DateTime.now(),
              photoUrls: uploadedPhotos,
              thermometerImageUrl: thermometerImageUrl,
            ),
          );
    }

    if (!mounted) return;
    setState(() => resultCode = code);
    if (selectedSevere.isNotEmpty) {
      await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EmergencyAlertPage()));
    }
  }

  Future<void> _uploadSymptomPhoto() async {
    await _uploadImage(folder: 'symptoms', onUrl: (url) => setState(() => uploadedPhotos.add(url)));
  }

  Future<void> _uploadThermometer() async {
    await _uploadImage(folder: 'thermometer', onUrl: (url) => setState(() => thermometerImageUrl = url));
  }

  Future<void> _uploadImage({required String folder, required void Function(String url) onUrl}) async {
    final uid = ref.read(authServiceProvider).currentUser?.uid;
    if (uid == null) return;
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 75);
    if (picked == null) return;
    final url = await ref.read(storageServiceProvider).uploadUserImage(uid: uid, folder: folder, file: File(picked.path));
    onUrl(url);
  }
}

class EmergencyAlertPage extends StatelessWidget {
  const EmergencyAlertPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade900,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              const Icon(Icons.warning, size: 72, color: Colors.white),
              const SizedBox(height: 12),
              const Text('EMERGENCY ALERT', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Severe symptoms detected. Seek medical attention immediately.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => launchUrl(Uri.parse('tel:911')),
                icon: const Icon(Icons.call),
                label: const Text('Call emergency hotline'),
              ),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: () => launchUrl(Uri.parse('https://www.google.com/maps/search/hospital+near+me')),
                icon: const Icon(Icons.local_hospital),
                label: const Text('Nearby hospital locator'),
              ),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: () => launchUrl(Uri.parse('https://www.google.com/maps/search/barangay+health+center')),
                icon: const Icon(Icons.map),
                label: const Text('Barangay health center map'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
