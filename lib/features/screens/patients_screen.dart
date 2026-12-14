import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/business/authentication.dart';
import 'package:patients/business/patients.dart';
import 'package:patients/features/patient_new/patient_new.dart';
import 'package:patients/features/patient_new/visits.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class PatientsScreen extends SignalWidget {
  const PatientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final patients = context.of(patientsProvider);
    final authentication = context.of(authenticationProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Patients'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push(const VisitsView()),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authentication.logout(context.popToRoot),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: patients.patientsRepository.patientsSignal.isEmpty
          ? const EmptyListView()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: patients.patientsRepository.patientsSignal().length,
              itemBuilder: (context, index) {
                final patient = patients.patientsRepository.patientsSignal
                    .elementAt(index);
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      patient.name.isNotEmpty
                          ? patient.name[0].toUpperCase()
                          : 'P',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    patient.name.isNotEmpty ? patient.name : 'Unnamed Patient',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(patient.gender),
                      Text(
                        patient.dateOfBirth == null
                            ? 'Unknown'
                            : DateFormat(
                                'MMM d, y',
                              ).format(patient.dateOfBirth!),
                      ),
                    ],
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    context.push(
                      PatientNewView(patient: patient),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: patients.onPatientAdded,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class EmptyListView extends StatelessWidget {
  const EmptyListView({super.key});

  @override
  Widget build(BuildContext context) {
    final patients = context.of(patientsProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 64,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          const Text('No patients found'),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: patients.onPatientAdded,
            icon: const Icon(Icons.add),
            label: const Text('Add Patient'),
          ),
        ],
      ),
    );
  }
}

class ErrorPatientsView extends StatelessWidget {
  final VoidCallback onRetry;
  final String error;
  const ErrorPatientsView({
    super.key,
    required this.onRetry,
    required this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text('Error loading patients: $error'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => onRetry(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
