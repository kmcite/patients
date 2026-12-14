import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_core.dart';

final searchProvider = provider(
  (ref) => SearchProvider(ref(patientsRepositoryProvider)),
);

class SearchProvider {
  final PatientsRepository patientsRepository;

  SearchProvider(this.patientsRepository);

  final searchQuery = signal(
    '',
    debugLabel: 'search.query',
  );
  late final searchResultsSignal = computed<List<PatientNew>>(
    () {
      final query = searchQuery.toLowerCase();
      if (query.isEmpty) {
        return [];
      } else {
        return patientsRepository.patientsSignal.value.where(
          (patient) {
            return patient.name.toLowerCase().contains(query)
            // ||
            // patient.email.toLowerCase().contains(query) ||
            // (patient.contact.target?.mnp.contains(query) == true)
            ;
          },
        ).toList();
      }
    },
    debugLabel: 'search.searchResults',
  );
}
