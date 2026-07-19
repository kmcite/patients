// lib/ui/patients/patient/patient_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';

final visitProvider = provider((ref) => VisitBloc());

class VisitBloc {
  late VisitsRepository visitsRepository;
  late PatientsRepository patientsRepository;
  List<PatientNew> get patients => patientsRepository.patientsSignal();

  late final Visit visit
      // = widget.initialVisit ?? Visit()
      ;
  late final _dateFormat = DateFormat('MMM d, y - hh:mm a');
  late PatientNew? patient
      // = widget.patient ?? _visit.patient.target
      ;
  String get encounterType => visit.encounterType;
  String get diagnosis => visit.diagnosis;
  String get management => visit.management;
  String get examination => visit.examination;
  String get presentation => visit.presentation;
  String get investigation => visit.investigation;
  DateTime get when => visit.when;
  String get formedWhen => _dateFormat.format(visit.when);
  int? get patientId => patient?.id;

  PatientNew? getById(int id) {
    return null;

    // return patientsRepository.getById(id);
  }

  void onPatientChanged(int? patient) {
    if (patient == null) return;
    // final pt = patientsRepository.getById(patient);
    // _visit.patient.target = pt;
  }

  void onEncounterTypeChanged(String encounterType) {
    visit.encounterType = encounterType;
  }

  void onDiagnosisChanged(String diagnosis) {
    visit.diagnosis = diagnosis;
  }

  void onManagementChanged(String management) {
    visit.management = management;
  }

  void onWhenChanged(DateTime when, BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: visit.when,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date == null) return;
    final time = await showTimePicker(
      // ignore: use_build_context_synchronously
      context: context,
      initialTime: TimeOfDay.fromDateTime(visit.when),
    );
    if (time != null) {
      final newDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      visit.when = newDateTime;
    }
  }

  void onSaved(BuildContext context) {
    // visitsRepository.put(_visit);
    context.pop();
  }

  void onInvestigationChanged(String value) {
    visit.investigation = value;
  }

  void onPresentationChanged(String value) {
    visit.presentation = value;
  }

  void onExaminationChanged(String value) {
    visit.examination = value;
  }
}
