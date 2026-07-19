//     on<NavigateToAddTypeDialogEvent>(
//       (event) {
//         navigator.toDialog(AddPatientTypeDialog());
//       },
//     );
//     on<UpdatePatientTypeEvent>(
//       (event) {
//         patientTypesRepository(event.patientType);
//       },
//     );
//     on<RemovePatientTypeEvent>(
//       (event) {
//         patientTypesRepository.remove(event.id);
//       },
//     );

class PatientTypesBloc {
  // late final patientTypesRepository = watch<PatientTypesRepository>();
  // void onPatientTypeAdded(PatientType patientType) {
  //   patientTypesRepository.put(patientType);
  // }
}
