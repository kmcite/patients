import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';

final visitsProvider = provider((ref) => VisitsBloc());

class VisitsBloc {
  late VisitsRepository visitsRepository;

  List<Visit> get visits => visitsRepository.visitsSignal();

  void onVisitRemoved(Visit visit) {
    // visitsRepository.remove(visit);
  }
}
