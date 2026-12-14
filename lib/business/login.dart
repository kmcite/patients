import 'package:patients/models/patient.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

abstract class AuthState {
  const AuthState();
}

class DoctorAuthenticated extends AuthState {}

class UnAuthenticated extends AuthState {}

class PatientAuthenticated extends AuthState {
  final PatientNew patient;
  const PatientAuthenticated(this.patient);
}

final loginProvider = provider((ref) => LoginController());

class LoginController {
  final auth = signal<AuthState>(UnAuthenticated());

  void login() {
    if (true) auth.set(DoctorAuthenticated());
  }

  void logout() {
    auth.set(UnAuthenticated());
  }
}
