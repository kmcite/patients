import 'package:flutter/foundation.dart';
import 'package:patients/features/patient_shell/shell.dart';
import 'package:patients/features/screens/authentication.dart';
import 'package:patients/features/doctor_shell/doctor_shell_screen.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_core.dart';

final authenticationProvider = provider(
  (ref) => AuthenticationProvider(
    // ref(calculateTotalDutyHoursRepositoryProvider),
    // ref(dutiesRepositoryProvider),
    // ref(hospitalRepositoryProvider),
    // ref(patientsRepositoryProvider),
    // ref(upcomingDutyFinderProvider),
    // ref(userRepositoryProvider),
  ),
);

class AuthenticationProvider {
  final name = signal(
    'Adn',
    debugLabel: 'authentication.name',
  );
  final email = signal(
    'adn@gmail.com',
    debugLabel: 'authentication.email',
  );
  final password = signal(
    '1234',
    debugLabel: 'authentication.password',
  );

  final indexSignal = signal(
    0,
    debugLabel: 'authentication.index',
  );

  final authenticationSignal = signal(
    false,
    debugLabel: 'authentication.authentication',
  );

  Future<void> login() async {
    authenticationSignal.set(true);
  }

  Future<void> bypassLogin() async {
    authenticationSignal.set(true);
  }

  late final invalidCredentials = computed(() {
    return email.isEmpty || password.isEmpty;
  });

  Future<void> logout(VoidCallback popToRoot) async {
    authenticationSignal.set(false);
    popToRoot();
  }

  // String get userName =>
  //       authenticationRepository.currentUser?.name ?? 'Unknown';
  // String get userEmail =>
  //     authenticationRepository.currentUser?.email ?? 'Unknown';
  // String get userType =>
  //     authenticationRepository.currentUser?.userType.name ?? 'Unknown';

  late final view = computed(
    () {
      if (authenticationSignal.value) {
        if (indexSignal.value == 0) {
          return DoctorShellScreen();
        } else {
          return ShellScreen();
        }
      } else {
        return AuthenticationScreen();
      }
    },
    debugLabel: 'authentication.view',
  );
}
