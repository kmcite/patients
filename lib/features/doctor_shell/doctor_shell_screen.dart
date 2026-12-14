import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/business/patients.dart';
import 'package:patients/business/settings.dart';
import 'package:patients/features/app_drawer.dart';
import 'package:patients/features/new_quick_patient.dart';
import 'package:patients/features/settings.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class DoctorShellScreen extends SignalWidget {
  const DoctorShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = context.of(settingsProvider);
    final patients = context.of(patientsProvider);
    final dark = settings.darkSignal.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wellcome doctor'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            context.push(AppDrawer());
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // navigator.to(const UserPage());
            },
          ),
          IconButton(
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              // controller.toggleDark;
              settings.onThemeModeToggled();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        Icon(
                          Icons.local_hospital,
                          color: theme.colorScheme.primary,
                          size: 28,
                        ),
                        Text(
                          'Welcome..!',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      settings.hospitalNameSignal.value,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Statistics Cards
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Total Patients',
                    value: '${patients.patientsCount}',
                    icon: Icons.people,
                    color: theme.colorScheme.primary,
                  ),
                ),
                Expanded(
                  child: StatCard(
                    title: 'Today\'s Visits',
                    value: '12',
                    icon: Icons.today,
                    color: theme.colorScheme.secondary,
                  ),
                ),
              ],
            ),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: [
                ActionCard(
                  title: 'Patients',
                  icon: Icons.people,
                  color: theme.colorScheme.primary,
                  onTap: () {
                    // navigator.to(const PatientsView());
                  },
                ),
                ActionCard(
                  title: 'Appointments',
                  icon: Icons.calendar_today,
                  color: theme.colorScheme.secondary,
                  onTap: () {
                    // navigator.to(const AppointmentsPage());
                  },
                ),
                ActionCard(
                  title: 'Investigations',
                  icon: Icons.science,
                  color: theme.colorScheme.tertiary,
                  onTap: () {
                    // navigator.to(const InvestigationsPage());
                  },
                ),
                ActionCard(
                  title: 'Settings',
                  icon: Icons.settings,
                  color: theme.colorScheme.outline,
                  onTap: () {
                    context.push(const SettingsPage());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.pushDialog(const NewQuickPatientView());
        },
        icon: const Icon(Icons.add),
        label: const Text('New Patient'),
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              spacing: 8,
              children: [
                Icon(icon, color: color, size: 24),
                const Spacer(),
                Text(
                  value,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(
                    // red: theme.colorScheme.primary.red,
                    // green: theme.colorScheme.primary.green,
                    // blue: theme.colorScheme.primary.blue,
                    alpha: 0.1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: color,
                ),
              ),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
