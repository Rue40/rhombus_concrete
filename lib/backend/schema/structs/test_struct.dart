// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class TestStruct extends FFFirebaseStruct {
  TestStruct({
    String? samplestring,
    int? sampleno,
    int? cuberef,
    double? density,
    double? strength,
    int? age,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _samplestring = samplestring,
        _sampleno = sampleno,
        _cuberef = cuberef,
        _density = density,
        _strength = strength,
        _age = age,
        super(firestoreUtilData);

  // "samplestring" field.
  String? _samplestring;
  String get samplestring => _samplestring ?? '';
  set samplestring(String? val) => _samplestring = val;

  bool hasSamplestring() => _samplestring != null;

  // "sampleno" field.
  int? _sampleno;
  int get sampleno => _sampleno ?? 0;
  set sampleno(int? val) => _sampleno = val;

  void incrementSampleno(int amount) => sampleno = sampleno + amount;

  bool hasSampleno() => _sampleno != null;

  // "cuberef" field.
  int? _cuberef;
  int get cuberef => _cuberef ?? 0;
  set cuberef(int? val) => _cuberef = val;

  void incrementCuberef(int amount) => cuberef = cuberef + amount;

  bool hasCuberef() => _cuberef != null;

  // "density" field.
  double? _density;
  double get density => _density ?? 0.0;
  set density(double? val) => _density = val;

  void incrementDensity(double amount) => density = density + amount;

  bool hasDensity() => _density != null;

  // "strength" field.
  double? _strength;
  double get strength => _strength ?? 0.0;
  set strength(double? val) => _strength = val;

  void incrementStrength(double amount) => strength = strength + amount;

  bool hasStrength() => _strength != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  set age(int? val) => _age = val;

  void incrementAge(int amount) => age = age + amount;

  bool hasAge() => _age != null;

  static TestStruct fromMap(Map<String, dynamic> data) => TestStruct(
        samplestring: data['samplestring'] as String?,
        sampleno: castToType<int>(data['sampleno']),
        cuberef: castToType<int>(data['cuberef']),
        density: castToType<double>(data['density']),
        strength: castToType<double>(data['strength']),
        age: castToType<int>(data['age']),
      );

  static TestStruct? maybeFromMap(dynamic data) =>
      data is Map ? TestStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'samplestring': _samplestring,
        'sampleno': _sampleno,
        'cuberef': _cuberef,
        'density': _density,
        'strength': _strength,
        'age': _age,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'samplestring': serializeParam(
          _samplestring,
          ParamType.String,
        ),
        'sampleno': serializeParam(
          _sampleno,
          ParamType.int,
        ),
        'cuberef': serializeParam(
          _cuberef,
          ParamType.int,
        ),
        'density': serializeParam(
          _density,
          ParamType.double,
        ),
        'strength': serializeParam(
          _strength,
          ParamType.double,
        ),
        'age': serializeParam(
          _age,
          ParamType.int,
        ),
      }.withoutNulls;

  static TestStruct fromSerializableMap(Map<String, dynamic> data) =>
      TestStruct(
        samplestring: deserializeParam(
          data['samplestring'],
          ParamType.String,
          false,
        ),
        sampleno: deserializeParam(
          data['sampleno'],
          ParamType.int,
          false,
        ),
        cuberef: deserializeParam(
          data['cuberef'],
          ParamType.int,
          false,
        ),
        density: deserializeParam(
          data['density'],
          ParamType.double,
          false,
        ),
        strength: deserializeParam(
          data['strength'],
          ParamType.double,
          false,
        ),
        age: deserializeParam(
          data['age'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'TestStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TestStruct &&
        samplestring == other.samplestring &&
        sampleno == other.sampleno &&
        cuberef == other.cuberef &&
        density == other.density &&
        strength == other.strength &&
        age == other.age;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([samplestring, sampleno, cuberef, density, strength, age]);
}

TestStruct createTestStruct({
  String? samplestring,
  int? sampleno,
  int? cuberef,
  double? density,
  double? strength,
  int? age,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TestStruct(
      samplestring: samplestring,
      sampleno: sampleno,
      cuberef: cuberef,
      density: density,
      strength: strength,
      age: age,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TestStruct? updateTestStruct(
  TestStruct? test, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    test
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTestStructData(
  Map<String, dynamic> firestoreData,
  TestStruct? test,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (test == null) {
    return;
  }
  if (test.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && test.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final testData = getTestFirestoreData(test, forFieldValue);
  final nestedData = testData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = test.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTestFirestoreData(
  TestStruct? test, [
  bool forFieldValue = false,
]) {
  if (test == null) {
    return {};
  }
  final firestoreData = mapToFirestore(test.toMap());

  // Add any Firestore field values
  test.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTestListFirestoreData(
  List<TestStruct>? tests,
) =>
    tests?.map((e) => getTestFirestoreData(e, true)).toList() ?? [];
