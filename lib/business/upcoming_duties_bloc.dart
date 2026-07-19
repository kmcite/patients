import 'package:patients/models/duty.dart';
import 'package:patients/repositories/duties_repository.dart';
import 'package:patients/repositories/upcoming_duty_finder.dart';
import 'package:patients/utils/locator.dart';

final upcomingDutiesProvider = provider((ref) => UpcomingDutiesBloc());

class UpcomingDutiesBloc {
  late final DutiesRepository dutiesRepository;
  late final UpcomingDutyFinder upcomingDutyFinder;

  List<Duty> get duties => dutiesRepository.dutiesSignal();

  Duty? get upcomingDuty {
    if (duties.isEmpty) return null;
    return upcomingDutyFinder.findNextRosterEntry(DateTime.now(), duties);
  }
}
