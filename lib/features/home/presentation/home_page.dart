import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/states.dart';
import '../../admin/presentation/admin_dashboard_page.dart';
import '../../assessments/presentation/lifestyle_risk_page.dart';
import '../../assessments/presentation/symptom_assessment_page.dart';
import '../../awareness/presentation/awareness_page.dart';
import '../../mitigation/presentation/mitigation_page.dart';
import 'maps_overview_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherFuture = ref.watch(weatherServiceProvider).getWeather('Iloilo City');
    return RefreshIndicator(
      onRefresh: () async {},
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Welcome to BANTAY-DENGUE', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          const AppCard(
            child: ListTile(
              title: Text('Awareness Level: Intermediate'),
              subtitle: Text('Points: 120 • Rank: #8'),
              trailing: CircleAvatar(child: Icon(Icons.shield_outlined)),
            ),
          ),
          const SizedBox(height: 12),
          FutureBuilder(
            future: weatherFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const AppCard(child: SkeletonBox(height: 64));
              final weather = snapshot.data!;
              return AppCard(
                child: ListTile(
                  title: const Text('Weather (service layer)'),
                  subtitle: Text('${weather.condition} • ${weather.temperature}°C • Rain ${weather.rainChance}%'),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          const AppCard(
            child: ListTile(
              leading: Icon(Icons.warning_amber, color: Colors.red),
              title: Text('Dengue Alert Banner'),
              subtitle: Text('Moderate alert in selected barangays. Keep surroundings clean.'),
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(isCurved: true, spots: const [FlSpot(0, 1), FlSpot(1, 2), FlSpot(2, 1.5), FlSpot(3, 3)]),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FeatureBtn('Lifestyle Risk Evaluation', Icons.rule, () => _go(context, const LifestyleRiskPage())),
              _FeatureBtn('Health Symptom Assessment', Icons.monitor_heart, () => _go(context, const SymptomAssessmentPage())),
              _FeatureBtn('Mosquito-Prone Area Mitigation', Icons.cleaning_services, () => _go(context, const MitigationPage())),
              _FeatureBtn('Dengue Awareness Campaign', Icons.school, () => _go(context, const AwarenessPage())),
              _FeatureBtn('Area Risk Maps', Icons.map, () => _go(context, const MapsOverviewPage())),
              _FeatureBtn('Admin Dashboard', Icons.admin_panel_settings, () => _go(context, const AdminDashboardPage())),
            ],
          ),
        ],
      ),
    );
  }

  void _go(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }
}

class _FeatureBtn extends StatelessWidget {
  const _FeatureBtn(this.label, this.icon, this.onTap);
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 165,
      child: ElevatedButton.icon(onPressed: onTap, icon: Icon(icon), label: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis)),
    );
  }
}
