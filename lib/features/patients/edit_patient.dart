import 'package:flutter/material.dart';
import 'package:patients/business/edit_patient_2.dart';
import 'package:patients/models/patient.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class EditPatientView extends SignalWidget {
  final PatientNew patient;

  const EditPatientView({super.key, required this.patient});
  @override
  Widget build(BuildContext context) {
    final editPatient = context.of(editPatientProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(patient.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: editPatient.onPatientSaved,
            tooltip: 'Save',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          spacing: 8,
          children: [
            TextFormField(
              initialValue: patient.name,
              onChanged: (value) => editPatient.onNameChanged(value),
            ),
            // TextFormField(
            //   initialValue: patient.email,
            //   onChanged: (value) => controller.onEmailChanged(value),
            // ),
            // TextFormField(
            //   initialValue: patient.contact.target?.mnp,
            //   onChanged: (value) => controller.onPhoneChanged(value),
            // ),
            ListTile(
              leading: CircleAvatar(
                child: Text(
                  patient.name.isNotEmpty ? patient.name[0].toUpperCase() : 'P',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                patient.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              // subtitle: Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     if (patient.email.isNotEmpty) Text('Email: ${patient.email}'),
              //     if (patient.contact.target?.mnp.isNotEmpty == true)
              //       Text('Phone: ${patient.contact.target!.mnp}'),
              //     Text('Age: ${patient.age}'),
              //   ],
              // ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // navigator.to(PatientPage(patient: patient));
              },
            ),
          ],
        ),
      ),
    );
  }
}
