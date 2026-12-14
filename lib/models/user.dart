class User {
  int id = 0;

  String name = 'Adn';
  String email = '';
  String phone = '';
  String specialization = '';
  String licenseNumber = '';

  DateTime jobStartedOn = DateTime(2022, 1, 19);
  DateTime? dateOfBirth;

  int showDurationInIndex = ShowDurationIn.hours.index;

  ShowDurationIn get showDurationIn =>
      ShowDurationIn.values[showDurationInIndex];

  set showDurationIn(ShowDurationIn value) {
    showDurationInIndex = value.index;
  }

  Duration get jobDuration => DateTime.now().difference(jobStartedOn);

  int get experienceYears => jobDuration.inDays ~/ 365;

  int? get age {
    if (dateOfBirth == null) return null;
    return DateTime.now().difference(dateOfBirth!).inDays ~/ 365;
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email)';
  }
}

enum ShowDurationIn {
  seconds,
  minutes,
  hours,
  days,
  months,
  years,
}