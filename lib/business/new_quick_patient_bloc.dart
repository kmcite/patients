import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';

final newQuickPatientProvider = provider((ref) => NewQuickPatientBloc());

class NewQuickPatientBloc {
  late PatientsRepository patientsRepository;

  String name = '';
  String email = '';
  String complaints = '';

  Future<void> onPatientAdded(BuildContext context) async {
    final patient = PatientNew()..name = name
        // ..email = email
        // ..complaints = complaints
        ;

    // Check if email is already taken
    final existingPatients = patientsRepository.patientsSignal();
    final isEmailTaken = existingPatients.any((p) => p.name == patient.name);

    if (isEmailTaken) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email already taken')),
      );
      return;
    }

    // patientsRepository.add(patient);
    context.pop();
  }

  void onCancelled(BuildContext context) => context.pop();

  void onNameChanged(String name) {
    this.name = name;
  }

  void onEmailChanged(String email) {
    this.email = email;
  }

  void onComplaintsChanged(String complaints) {
    this.complaints = complaints;
  }
}
