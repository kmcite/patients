// lib/ui/patients/patient/patient_screen.dart

// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:patients/business/visit_bloc.dart';
import 'package:patients/models/patient.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class VisitForm extends SignalWidget {
  final PatientNew? patient;
  final Visit? initialVisit;

  const VisitForm({
    super.key,
    this.patient,
    this.initialVisit,
  });

  @override
  Widget build(BuildContext context) {
    final controller = context.of(visitProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          initialVisit == null ? 'Add New Visit' : 'Edit Visit',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () => controller.onSaved(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            DropdownButtonFormField<int>(
              initialValue: controller.patientId,
              items: controller.patients
                  .map(
                    (p) => DropdownMenuItem(
                      value: p.id,
                      child: Text(controller.getById(p.id)?.name ?? ''),
                    ),
                  )
                  .toList(),
              onChanged: controller.onPatientChanged,
            ),
            // Date & Time Picker
            TextFormField(
              initialValue: controller.when.toString(),
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Date & Time',
                prefixIcon: Icon(Icons.calendar_today),
              ),
              onTap: () {
                // controller._selectDateTime(context);
              },
            ),

            // Encounter Type
            DropdownButtonFormField<String>(
              initialValue: controller.visit.encounterType,
              decoration: const InputDecoration(
                labelText: 'Encounter Type',
              ),
              items: const [
                DropdownMenuItem(
                  value: 'OPD',
                  child: Text('OPD'),
                ),
                DropdownMenuItem(
                  value: 'ER',
                  child: Text('Emergency Room'),
                ),
                DropdownMenuItem(
                  value: 'Ward',
                  child: Text('Ward'),
                ),
                DropdownMenuItem(
                  value: 'Follow-up',
                  child: Text('Follow-up'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  controller.visit.encounterType = value;
                }
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select encounter type';
                }
                return null;
              },
            ),

            // Diagnosis
            TextFormField(
              initialValue: controller.diagnosis,
              onChanged: (value) => controller.onDiagnosisChanged(value),
              decoration: const InputDecoration(
                labelText: 'Diagnosis',
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              textInputAction: TextInputAction.next,
            ),

            // Management
            TextFormField(
              initialValue: controller.management,
              onChanged: (value) => controller.onManagementChanged(value),
              decoration: const InputDecoration(
                labelText: 'Management',
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              textInputAction: TextInputAction.next,
            ),

            // Examination
            TextFormField(
              initialValue: controller.examination,
              onChanged: (value) => controller.onExaminationChanged(value),
              decoration: const InputDecoration(
                labelText: 'Examination Findings',
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              textInputAction: TextInputAction.next,
            ),

            // Presentation
            TextFormField(
              initialValue: controller.presentation,
              onChanged: (value) => controller.onPresentationChanged(value),
              decoration: const InputDecoration(
                labelText: 'Patient Presentation',
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              textInputAction: TextInputAction.next,
            ),

            // Investigation
            TextFormField(
              initialValue: controller.investigation,
              onChanged: (value) => controller.onInvestigationChanged(value),
              decoration: const InputDecoration(
                labelText: 'Investigations',
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              textInputAction: TextInputAction.done,
            ),
          ],
        ),
      ),
    );
  }
}
