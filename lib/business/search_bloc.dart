import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_core.dart';

final searchProvider =
    provider((ref) => SearchBloc(ref(patientsRepositoryProvider)));

class SearchBloc {
  final PatientsRepository patientsRepository;

  SearchBloc(this.patientsRepository);

  // final searchResultsSignal = listSignal(<PatientNew>[]);
  final searchQuery = signal('');
  late final searchResultsSignal = computed<List<PatientNew>>(() {
    final query = searchQuery.toLowerCase();
    if (query.isEmpty) {
      return [];
    } else {
      final allPatients = patientsRepository.patientsSignal.value;
      return allPatients.where(
        (patient) {
          return patient.name.toLowerCase().contains(query)
              // ||
              // patient.email.toLowerCase().contains(query) ||
              // (patient.contact.target?.mnp.contains(query) == true)
              ;
        },
      ).toList();
    }
  });
}
