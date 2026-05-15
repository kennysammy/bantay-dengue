class AssessmentResult {
  const AssessmentResult({required this.percent, required this.label, required this.recommendations});
  final double percent;
  final String label;
  final List<String> recommendations;
}

class AssessmentEngine {
  static AssessmentResult evaluateLifestyleRisk(Map<String, bool> answers) {
    final total = answers.length;
    if (total == 0) return const AssessmentResult(percent: 0, label: 'LOW', recommendations: []);
    final positive = answers.values.where((e) => e).length;
    final percent = (positive / total) * 100;
    final label = percent >= 70 ? 'HIGH' : (percent >= 35 ? 'MODERATE' : 'LOW');
    final recommendations = <String>[
      if (answers['Do you leave water containers uncovered?'] == true) 'Cover water containers.',
      if (answers['Is there stagnant water near your home?'] == true) 'Remove stagnant water weekly.',
      if (answers['Do you properly dispose of garbage?'] == false) 'Improve waste disposal practices.',
      if (answers['Do you use mosquito repellant?'] == false) 'Use repellant and mosquito nets.',
    ];
    return AssessmentResult(percent: percent, label: label, recommendations: recommendations);
  }

  static String evaluateSymptomCode({
    required List<String> severeSymptoms,
    required List<String> symptoms,
    required double temperature,
    required double severity,
  }) {
    if (severeSymptoms.isNotEmpty) return 'RED';
    final score = symptoms.length + (temperature >= 38 ? 2 : 0) + (severity >= 7 ? 2 : 0);
    if (score >= 7) return 'RED';
    if (score >= 4) return 'YELLOW';
    return 'GREEN';
  }
}
