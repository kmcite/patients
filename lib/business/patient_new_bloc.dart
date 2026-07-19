// lib/ui/patients/patient/patient_screen.dart

import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';

final patientNewProvider = provider((ref) => PatientNewBloc());

class PatientNewBloc {
  late PatientsRepository patientsRepository;
  late VisitsRepository visitsRepository;

  PatientNew get patient => PatientNew();

  List<Visit> get visits => visitsRepository.visitsSignal();
  List<PatientNew> get patients => patientsRepository.patientsSignal();

  // late final PatientsRepository patientsRepository = watch();
  void onVisitSaved(Visit visit) {
    // Always set the forward relation
    visit.patient.target = patient;
    // visitsRepository.put(visit);
    // No need to put patient here, backlink updates automatically
  }

  void onPatientRemoved() {
    // Cascade delete all visits of this patient
    // for (final v in patient.visits) {
    //   // visitsRepository.remove(v);
    // }
    // patientsRepository.remove(patient);
  }
}
