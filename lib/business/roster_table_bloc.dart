import 'package:patients/models/duty.dart';
import 'package:patients/repositories/duties_repository.dart';
import 'package:patients/utils/locator.dart';

final rosterTableProvider = provider((ref) => RosterTableBloc());

class RosterTableBloc {
  late final DutiesRepository dutiesRepository;

  List<Duty> get duties => dutiesRepository.dutiesSignal();

  void toggleDuty(DayType day, ShiftType shift) {
    // try {
    //   final existingDuty = duties.firstWhere(
    //     (duty) => duty.dayType() == day && duty.shiftType() == shift,
    //   );
    //   // dutiesRepository.removeDuty(existingDuty);
    // } catch (e) {
    //   // Duty doesn't exist, create new one
    //   final newDuty = Duty()
    //     ..dayType(day)
    //     ..shiftType(shift);
    //   // dutiesRepository.addDuty(newDuty);
    // }
  }

  bool isDutyScheduled(DayType day, ShiftType shift) {
    return duties.any(
      (duty) => duty.dayType() == day && duty.shiftType() == shift,
    );
  }
}
