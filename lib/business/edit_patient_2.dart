import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';

final editPatientProvider = provider((ref) => EditPatientBloc());

class EditPatientBloc {
  late PatientsRepository patientsRepository;
  late PatientNew patient;

  void onNameChanged(String name) {
    patient.name = name;
  }

  void onEmailChanged(String email) {
    // patient.email = email;
  }

  void onPhoneChanged(String phone) {
    // patient.contact.target!.mnp = phone;
  }

  void onPatientSaved() {
    // patientsRepository.put(patient);
    // navigator.back();
  }
}
