import 'package:patients/models/user.dart';
import 'package:patients/repositories/user_repository.dart';
import 'package:patients/utils/locator.dart';

final userProvider = provider((ref) => UserBloc());

class UserBloc {
  late final UserRepository userRepository;

  Duration get jobDuration => userRepository.userSignal().jobDuration;
  String get name => userRepository.userSignal().name;
  ShowDurationIn get showDurationIn =>
      userRepository.userSignal().showDurationIn;
  DateTime get jobStartedOn => userRepository.userSignal().jobStartedOn;

  void setName(String name) => userRepository.setName(name);
  void setJobStartedOn(DateTime date) => userRepository.setJobStartedOn(date);
  void toggleShowDurationIn() => userRepository.toggleShowDurationIn();
}
