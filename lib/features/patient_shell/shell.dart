import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/features/screens/authentication.dart';
import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class ShellScreen extends SignalWidget {
  const ShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shellPatient = context.of(shellPatientProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, ${shellPatient.name}'),
        centerTitle: true,
        actions: [
          IconButton.outlined(
            onPressed: () {
              shellPatient.addNewVisit();
            },
            icon: Icon(Icons.plus_one),
          ),
          SizedBox(width: 2),
          IconButton.outlined(
            onPressed: () {
              shellPatient.logout();
              context.clearAndPush(AuthenticationScreen());
            },
            icon: Icon(Icons.logout),
          ),

          SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Container(
            margin: .all(8),

            padding: .all(8),
            decoration: BoxDecoration(
              borderRadius: .circular(8),
              boxShadow: [
                .new(spreadRadius: 1, blurRadius: 3),
              ],
            ),
            child: Text('Total Visits this patient had'),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: .circular(8),
              boxShadow: [
                .new(),
              ],
            ),
            margin: .all(8),
            padding: .all(8),
            child: Text(
              shellPatient.visits.length.toString(),
              style: .new(
                fontSize: 32,
                fontWeight: .w300,
              ),
            ),
          ),
          for (final visit in shellPatient)
            Container(
              padding: .all(4),
              decoration: BoxDecoration(
                borderRadius: .circular(16),
                boxShadow: [
                  .new(),
                  .new(spreadRadius: 1, blurRadius: 3),
                ],
              ),
              child: Text(visit.json),
            ),
        ],
      ),
    );
  }
}

final shellPatientProvider = provider(
  (ref) => ShellPatientController(ref(visitsRepositoryProvider)),
);

class ShellPatientController extends Iterable<Visit> {
  final VisitsRepository visitsRepository;
  ShellPatientController(this.visitsRepository);
  final signedInPatient = signal<PatientNew?>(
    null,
    debugLabel: 'patientModule.shellPatient.signedInPatient',
  );
  late final name = computed(
    () => signedInPatient.value?.name ?? 'Unknown',
    debugLabel: 'patientModule.shellPatient.name',
  );
  late final visits = computed(
    () => signedInPatient.value?.visits ?? <Visit>[],
    debugLabel: 'patientModule.shellPatient.visits',
  );
  void onSignedIn(PatientNew pt) {
    signedInPatient.set(pt);
  }

  @override
  Iterator<Visit> get iterator => visits.iterator;

  void addNewVisit() {
    final visit = Visit()
      ..patient.target = signedInPatient.value
      ..diagnosis = "NEW_ENTRY_DX"
      ..encounterType = 'DNK'
      ..presentation = "cough,fever,htn";
    visitsRepository.put(visit);
  }

  void logout() {
    signedInPatient.value = null;
  }
}
