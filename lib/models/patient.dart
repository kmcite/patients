import 'package:patients/utils/entity_ref.dart';

class PatientNew {
  PatientNew();

  int id = 0;
  String name = '';
  String gender = 'male';
  DateTime? dateOfBirth;
  final List<Visit> visits = [];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'gender': gender,
        if (dateOfBirth != null)
          'dateOfBirth': dateOfBirth!.toIso8601String(),
      };

  factory PatientNew.fromJson(Map<String, dynamic> json) {
    return PatientNew()
      ..id = json['id'] as int? ?? 0
      ..name = json['name'] as String? ?? ''
      ..gender = json['gender'] as String? ?? 'male'
      ..dateOfBirth = json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'] as String)
          : null;
  }
}

class Visit {
  Visit();

  int id = 0;

  final EntityRef<PatientNew> patient = EntityRef<PatientNew>();

  DateTime when = DateTime.now();
  String encounterType = 'OPD';
  String diagnosis = '';
  String management = '';
  String examination = '';
  String presentation = '';
  String investigation = '';
  String json = '';

  Map<String, dynamic> toJson() => {
        'id': id,
        'patientId': patient.targetId,
        'when': when.toIso8601String(),
        'encounterType': encounterType,
        'diagnosis': diagnosis,
        'management': management,
        'examination': examination,
        'presentation': presentation,
        'investigation': investigation,
        'json': json,
      };

  factory Visit.fromJson(Map<String, dynamic> json) {
    return Visit()
      ..id = json['id'] as int? ?? 0
      ..patient.targetId = json['patientId'] as int? ?? 0
      ..when = json['when'] != null
          ? DateTime.parse(json['when'] as String)
          : DateTime.now()
      ..encounterType = json['encounterType'] as String? ?? 'OPD'
      ..diagnosis = json['diagnosis'] as String? ?? ''
      ..management = json['management'] as String? ?? ''
      ..examination = json['examination'] as String? ?? ''
      ..presentation = json['presentation'] as String? ?? ''
      ..investigation = json['investigation'] as String? ?? ''
      ..json = json['json'] as String? ?? '';
  }
}