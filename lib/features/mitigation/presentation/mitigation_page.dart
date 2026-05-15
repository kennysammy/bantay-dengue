import 'dart:io';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/models/cleanup_task.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/points_engine.dart';

class MitigationPage extends ConsumerStatefulWidget {
  const MitigationPage({super.key});

  @override
  ConsumerState<MitigationPage> createState() => _MitigationPageState();
}

class _MitigationPageState extends ConsumerState<MitigationPage> {
  final checklist = {
    'Flower pots': false,
    'Roof gutters': false,
    'Water containers': false,
    'Buckets': false,
    'Old tires': false,
    'Drainage canals': false,
    'Bathroom corners': false,
    'Plant trays': false,
    'Trash areas': false,
  };
  String? beforeImageUrl;
  String? afterImageUrl;

  @override
  Widget build(BuildContext context) {
    final completed = checklist.values.where((e) => e).length;
    final score = ((completed / checklist.length) * 100).round();
    final points = PointsEngine.total(
      loggedInToday: true,
      uploadedTasks: completed,
      completedInspection: completed == checklist.length,
      hasWeeklyStreak: completed >= 7,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Mosquito-Prone Area Mitigation')),
      body: RefreshIndicator(
        onRefresh: () async {},
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Daily Cleanup Tasks'),
            ...checklist.keys.map(
              (k) => CheckboxListTile(
                value: checklist[k],
                title: Text(k),
                onChanged: (v) => setState(() => checklist[k] = v ?? false),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mosquito Safety Score: $score'),
                    Text('Points earned: $points'),
                    const Text('Badges: Dengue Defender, Clean Community Hero, Mosquito Hunter, Health Guardian'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton.icon(onPressed: _uploadBefore, icon: const Icon(Icons.photo_camera_back), label: const Text('Upload before photo')),
                        OutlinedButton.icon(onPressed: _uploadAfter, icon: const Icon(Icons.image), label: const Text('Upload after photo')),
                      ],
                    ),
                    if (beforeImageUrl != null || afterImageUrl != null)
                      Text('Uploads ready • before: ${beforeImageUrl != null ? 'yes' : 'no'} • after: ${afterImageUrl != null ? 'yes' : 'no'}'),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: completed.toDouble())]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: (checklist.length - completed).toDouble())]),
                  ],
                ),
              ),
            ),
            const Text('AI image analysis simulation: based on checklist completion + uploaded task consistency.'),
            const SizedBox(height: 8),
            const Text('Before/after cleanup photo uploads are implemented via Firebase Storage service path users/{uid}/cleanup/.'),
          ],
        ),
      ),
    );
  }

  Future<void> _uploadBefore() async {
    await _uploadImage(folder: 'cleanup_before', onUrl: (url) => setState(() => beforeImageUrl = url));
  }

  Future<void> _uploadAfter() async {
    await _uploadImage(folder: 'cleanup_after', onUrl: (url) => setState(() => afterImageUrl = url));
  }

  Future<void> _uploadImage({required String folder, required void Function(String url) onUrl}) async {
    final uid = ref.read(authServiceProvider).currentUser?.uid;
    if (uid == null) return;
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 75);
    if (picked == null) return;
    final url = await ref.read(storageServiceProvider).uploadUserImage(uid: uid, folder: folder, file: File(picked.path));
    onUrl(url);

    await ref.read(firestoreServiceProvider).saveCleanupTask(
          CleanupTask(
            id: '',
            userId: uid,
            title: folder,
            completed: folder == 'cleanup_after',
            beforeImage: folder == 'cleanup_before' ? url : beforeImageUrl,
            afterImage: folder == 'cleanup_after' ? url : afterImageUrl,
            createdAt: DateTime.now(),
          ),
        );
  }
}
