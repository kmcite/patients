import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';

class EditPatientBloc {
  late PatientsRepository patientsRepository;
  late VisitsRepository visitsRepository;
  late PatientNew patient;
  void onNameChnaged(String name) {
    patient.name = name;
  }

  void onVisitRemoved(Visit visit) {
    // If you want to keep the visit but unlink from patient:
    visit.patient.target = null;
    // visitsRepository.put(visit);

    // If you want to delete the visit completely:
    // visitsRepository.remove(visit);
  }

  void onGenderChanged(String gender) {
    patient.gender = gender;
    // notifyListeners();
  }

  void onSave() {
    // Save the patient itself
    // patientsRepository.put(patient);
    // navigator.back();
  }
}
