import 'package:patients/repositories/calculate_total_duty_hours.dart';
import 'package:patients/repositories/duties_repository.dart';
import 'package:patients/utils/locator.dart';

final dutyRosterProvider = provider((ref) => DutyRosterBloc(
    ref(dutiesRepositoryProvider),
    ref(calculateTotalDutyHoursRepositoryProvider)));

class DutyRosterBloc {
  final DutiesRepository dutiesRepository;
  final CalculateTotalDutyHoursRepository calculateTotalDutyHoursRepository;

  DutyRosterBloc(
    this.dutiesRepository,
    this.calculateTotalDutyHoursRepository,
  );
  int get totalHours {
    final duration =
        calculateTotalDutyHoursRepository.caculateTotalDutyHours([]);
    return duration.inHours;
  }
}
