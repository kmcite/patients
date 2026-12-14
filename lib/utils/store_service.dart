import 'dart:async';

import 'package:patients/models/patient.dart';
import 'package:patients/utils/locator.dart';
import 'package:shared_database/shared_database.dart';

final storeServiceProvider = provider((ref) => StoreService());

class StoreService {
  static const _patientCollection = 'patients_patient_new';
  static const _visitCollection = 'patients_visit';

  var _initialized = false;
  final _patientController = StreamController<List<PatientNew>>.broadcast();
  final _visitController = StreamController<List<Visit>>.broadcast();

  List<PatientNew> _patients = [];
  List<Visit> _visits = [];

  Future<void> _ensureInit() async {
    if (_initialized) return;
    await SharedDatabase.open();
    await SharedDatabase.ensureCollection(_patientCollection);
    await SharedDatabase.ensureCollection(_visitCollection);
    await _reload();
    SharedDatabase.watchCollection(_patientCollection).listen((_) => _reload());
    SharedDatabase.watchCollection(_visitCollection).listen((_) => _reload());
    _initialized = true;
  }

  Future<void> _reload() async {
    final patientRecords = await SharedDatabase.getAll(_patientCollection);
    final visitRecords = await SharedDatabase.getAll(_visitCollection);

    _patients = patientRecords
        .map(
          (r) => PatientNew.fromJson({
            ...r.data,
            'id': int.tryParse(r.id) ?? r.data['id'],
          }),
        )
        .toList();
    _visits = visitRecords
        .map(
          (r) => Visit.fromJson({
            ...r.data,
            'id': int.tryParse(r.id) ?? r.data['id'],
          }),
        )
        .toList();

    final patientsById = {for (final p in _patients) p.id: p};
    for (final p in _patients) {
      p.visits.clear();
    }
    for (final visit in _visits) {
      visit.patient.target = patientsById[visit.patient.targetId];
      visit.patient.target?.visits.add(visit);
    }

    _patientController.add(List.unmodifiable(_patients));
    _visitController.add(List.unmodifiable(_visits));
  }

  int _nextId(Iterable<int> ids) =>
      ids.isEmpty ? 1 : ids.reduce((a, b) => a > b ? a : b) + 1;

  Stream<List<T>> watch<T>() async* {
    await _ensureInit();
    if (T == PatientNew) {
      yield List<T>.from(_patients);
      yield* _patientController.stream.map((l) => List<T>.from(l));
    } else if (T == Visit) {
      yield List<T>.from(_visits);
      yield* _visitController.stream.map((l) => List<T>.from(l));
    } else {
      throw ArgumentError('Unsupported type $T');
    }
  }

  Future<List<T>> getAll<T>() async {
    await _ensureInit();
    if (T == PatientNew) return List<T>.from(_patients);
    if (T == Visit) return List<T>.from(_visits);
    throw ArgumentError('Unsupported type $T');
  }

  Future<int> put<T>(T object) async {
    await _ensureInit();
    if (object is PatientNew) {
      if (object.id == 0) {
        object.id = _nextId(_patients.map((p) => p.id));
      }
      await SharedDatabase.put(
        _patientCollection,
        object.toJson(),
        id: '${object.id}',
      );
      await _reload();
      return object.id;
    }
    if (object is Visit) {
      if (object.id == 0) {
        object.id = _nextId(_visits.map((v) => v.id));
      }
      if (object.patient.target != null) {
        object.patient.targetId = object.patient.target!.id;
      }
      await SharedDatabase.put(
        _visitCollection,
        object.toJson(),
        id: '${object.id}',
      );
      await _reload();
      return object.id;
    }
    throw ArgumentError('Unsupported type $T');
  }

  Future<bool> remove<T>(int id) async {
    await _ensureInit();
    if (T == PatientNew) {
      await SharedDatabase.removeById(_patientCollection, '$id');
    } else if (T == Visit) {
      await SharedDatabase.removeById(_visitCollection, '$id');
    } else {
      throw ArgumentError('Unsupported type $T');
    }
    await _reload();
    return true;
  }
}