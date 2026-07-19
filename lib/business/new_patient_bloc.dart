import 'package:flutter/material.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';

final newPatientProvider = provider((ref) => NewPatientBloc());

class NewPatientBloc {
  late final PatientsRepository patientsRepository;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();
  final bloodGroupController = TextEditingController();
  final allergiesController = TextEditingController();
  final chronicConditionsController = TextEditingController();

  bool isMale = true;

  void setGender(bool? male) {
    isMale = male ?? true;
  }

  bool get canSave {
    return nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        ageController.text.isNotEmpty;
  }

  void savePatient() {
    // if (!canSave) return;

    // final patient = Patient()
    //   ..name = nameController.text
    //   ..email = emailController.text
    //   ..age = double.tryParse(ageController.text) ?? 0.0
    //   ..gender = isMale
    //   ..bloodGroup = bloodGroupController.text
    //   ..allergies = allergiesController.text
    //   ..chronicConditions = chronicConditionsController.text;

    // // Set phone number through contact
    // if (phoneController.text.isNotEmpty) {
    //   final contact = Contact()..mnp = phoneController.text;
    //   patient.contact.target = contact;
    // }

    // patientsRepository.put(patient);
  }

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    ageController.dispose();
    bloodGroupController.dispose();
    allergiesController.dispose();
    chronicConditionsController.dispose();
  }
}
