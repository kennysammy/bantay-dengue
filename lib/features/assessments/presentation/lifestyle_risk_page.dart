import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/assessment.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/assessment_engine.dart';

class LifestyleRiskPage extends ConsumerStatefulWidget {
  const LifestyleRiskPage({super.key});

  @override
  ConsumerState<LifestyleRiskPage> createState() => _LifestyleRiskPageState();
}

class _LifestyleRiskPageState extends ConsumerState<LifestyleRiskPage> {
  static const _questions = [
    'Do you leave water containers uncovered?',
    'Is there stagnant water near your home?',
    'Is your area flood-prone?',
    'Is your house near rivers or forests?',
    'How often do you clean your surroundings?',
    'Do you use mosquito repellant?',
    'Are your windows screened?',
    'Do you properly dispose of garbage?',
    'Are there open drainage systems nearby?',
    'Are there many mosquitoes in your area?',
  ];

  int _step = 0;
  final Map<String, bool> _answers = {};
  AssessmentResult? _result;

  @override
  void initState() {
    super.initState();
    _restoreProgress();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_step];

    return Scaffold(
      appBar: AppBar(title: const Text('Lifestyle Risk Evaluation')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _result != null
            ? _buildResult(context)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(value: (_step + 1) / _questions.length),
                  const SizedBox(height: 16),
                  Text('Question ${_step + 1}/${_questions.length}'),
                  const SizedBox(height: 8),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Card(
                      key: ValueKey(currentQuestion),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(currentQuestion),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _answer(false),
                          child: const Text('No / Good Practice'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: () => _answer(true),
                          child: const Text('Yes / Risky'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildResult(BuildContext context) {
    final color = _result!.label == 'HIGH'
        ? Colors.red
        : _result!.label == 'MODERATE'
            ? Colors.orange
            : Colors.green;

    return ListView(
      children: [
        Card(
          color: color.withOpacity(0.1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text('${_result!.label} RISK', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 20)),
                Text('${_result!.percent.toStringAsFixed(0)}% risk score'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text('Recommendations'),
        ..._result!.recommendations.map((e) => ListTile(leading: const Icon(Icons.check_circle), title: Text(e))),
        FilledButton(
          onPressed: () => setState(() {
            _step = 0;
            _answers.clear();
            _result = null;
          }),
          child: const Text('Retake'),
        ),
      ],
    );
  }

  Future<void> _answer(bool value) async {
    _answers[_questions[_step]] = value;
    await ref.read(localCacheServiceProvider).saveJson('lifestyle_progress', {
      'step': _step,
      'answers': _answers,
    });
    if (_step < _questions.length - 1) {
      setState(() => _step++);
      return;
    }
    final result = AssessmentEngine.evaluateLifestyleRisk(_answers);
    setState(() => _result = result);

    final uid = ref.read(authServiceProvider).currentUser?.uid;
    if (uid != null) {
      await ref.read(firestoreServiceProvider).saveAssessment(
            Assessment(
              id: '',
              userId: uid,
              type: 'lifestyle',
              riskLabel: result.label,
              riskPercent: result.percent,
              createdAt: DateTime.now(),
              answers: _answers,
            ),
          );
    }
    await ref.read(localCacheServiceProvider).saveJson('lifestyle_progress', {'step': 0, 'answers': {}});
  }

  Future<void> _restoreProgress() async {
    final saved = await ref.read(localCacheServiceProvider).getJson('lifestyle_progress');
    if (saved == null) return;
    final answers = Map<String, dynamic>.from(saved['answers'] ?? {});
    if (!mounted) return;
    setState(() {
      _step = (saved['step'] as int?)?.clamp(0, _questions.length - 1) ?? 0;
      _answers
        ..clear()
        ..addAll(answers.map((k, v) => MapEntry(k, v == true)));
    });
  }
}
