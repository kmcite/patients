import 'package:patients/repositories/hospital_repository.dart';
import 'package:patients/repositories/patients_repository.dart';

class HomeBloc {
  // late final SettingsRepository settingsRepository;
  late final PatientsRepository patientsRepository;
  late final HospitalRepository hospital;

  bool get dark {
    // return settingsRepository.value == ThemeMode.dark;
    return true;
  }

  int get patientsCount {
    return
        //  patientsRepository.value.length
        2;
  }

  void toggleDark() {
    if (dark) {
      // settingsRepository.update(ThemeMode.light);
    } else {
      // settingsRepository.update(ThemeMode.dark);
    }
  }
}
