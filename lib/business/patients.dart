import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_core.dart';

final patientsProvider =
    provider((ref) => PatientsProvider(ref(patientsRepositoryProvider)));

class PatientsProvider {
  final PatientsRepository patientsRepository;
  PatientsProvider(this.patientsRepository);
  late final patients = computed(() => patientsRepository.patientsSignal());
  late final patientsCount = computed(() => patients.length);

  void onPatientAdded() {
    // navigator.toDialog<Patient>(const NewQuickPatientView());
    // patientsRepository.put(PatientNew());
    patientsRepository.put(PatientNew());
  }
}
