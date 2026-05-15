import 'package:flutter/material.dart';

import 'lifestyle_risk_page.dart';
import 'symptom_assessment_page.dart';

class AssessmentsPage extends StatelessWidget {
  const AssessmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assessments')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Lifestyle Risk Evaluation'),
            subtitle: const Text('How prone is your lifestyle to dengue exposure?'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LifestyleRiskPage())),
          ),
          ListTile(
            title: const Text('Health Symptom Assessment'),
            subtitle: const Text('Do you show possible signs of dengue?'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SymptomAssessmentPage())),
          ),
        ],
      ),
    );
  }
}
