// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class CubetestStruct extends FFFirebaseStruct {
  CubetestStruct({
    double? weight,
    double? load,
    double? strength,
    double? density,
    int? refno,
    int? age,
    bool? itested,
    DateTime? datetested,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _weight = weight,
        _load = load,
        _strength = strength,
        _density = density,
        _refno = refno,
        _age = age,
        _itested = itested,
        _datetested = datetested,
        super(firestoreUtilData);

  // "weight" field.
  double? _weight;
  double get weight => _weight ?? 0.0;
  set weight(double? val) => _weight = val;

  void incrementWeight(double amount) => weight = weight + amount;

  bool hasWeight() => _weight != null;

  // "load" field.
  double? _load;
  double get load => _load ?? 0.0;
  set load(double? val) => _load = val;

  void incrementLoad(double amount) => load = load + amount;

  bool hasLoad() => _load != null;

  // "strength" field.
  double? _strength;
  double get strength => _strength ?? 0.0;
  set strength(double? val) => _strength = val;

  void incrementStrength(double amount) => strength = strength + amount;

  bool hasStrength() => _strength != null;

  // "density" field.
  double? _density;
  double get density => _density ?? 0.0;
  set density(double? val) => _density = val;

  void incrementDensity(double amount) => density = density + amount;

  bool hasDensity() => _density != null;

  // "refno" field.
  int? _refno;
  int get refno => _refno ?? 0;
  set refno(int? val) => _refno = val;

  void incrementRefno(int amount) => refno = refno + amount;

  bool hasRefno() => _refno != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  set age(int? val) => _age = val;

  void incrementAge(int amount) => age = age + amount;

  bool hasAge() => _age != null;

  // "itested" field.
  bool? _itested;
  bool get itested => _itested ?? true;
  set itested(bool? val) => _itested = val;

  bool hasItested() => _itested != null;

  // "datetested" field.
  DateTime? _datetested;
  DateTime? get datetested => _datetested;
  set datetested(DateTime? val) => _datetested = val;

  bool hasDatetested() => _datetested != null;

  static CubetestStruct fromMap(Map<String, dynamic> data) => CubetestStruct(
        weight: castToType<double>(data['weight']),
        load: castToType<double>(data['load']),
        strength: castToType<double>(data['strength']),
        density: castToType<double>(data['density']),
        refno: castToType<int>(data['refno']),
        age: castToType<int>(data['age']),
        itested: data['itested'] as bool?,
        datetested: data['datetested'] as DateTime?,
      );

  static CubetestStruct? maybeFromMap(dynamic data) =>
      data is Map ? CubetestStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'weight': _weight,
        'load': _load,
        'strength': _strength,
        'density': _density,
        'refno': _refno,
        'age': _age,
        'itested': _itested,
        'datetested': _datetested,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'weight': serializeParam(
          _weight,
          ParamType.double,
        ),
        'load': serializeParam(
          _load,
          ParamType.double,
        ),
        'strength': serializeParam(
          _strength,
          ParamType.double,
        ),
        'density': serializeParam(
          _density,
          ParamType.double,
        ),
        'refno': serializeParam(
          _refno,
          ParamType.int,
        ),
        'age': serializeParam(
          _age,
          ParamType.int,
        ),
        'itested': serializeParam(
          _itested,
          ParamType.bool,
        ),
        'datetested': serializeParam(
          _datetested,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static CubetestStruct fromSerializableMap(Map<String, dynamic> data) =>
      CubetestStruct(
        weight: deserializeParam(
          data['weight'],
          ParamType.double,
          false,
        ),
        load: deserializeParam(
          data['load'],
          ParamType.double,
          false,
        ),
        strength: deserializeParam(
          data['strength'],
          ParamType.double,
          false,
        ),
        density: deserializeParam(
          data['density'],
          ParamType.double,
          false,
        ),
        refno: deserializeParam(
          data['refno'],
          ParamType.int,
          false,
        ),
        age: deserializeParam(
          data['age'],
          ParamType.int,
          false,
        ),
        itested: deserializeParam(
          data['itested'],
          ParamType.bool,
          false,
        ),
        datetested: deserializeParam(
          data['datetested'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'CubetestStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CubetestStruct &&
        weight == other.weight &&
        load == other.load &&
        strength == other.strength &&
        density == other.density &&
        refno == other.refno &&
        age == other.age &&
        itested == other.itested &&
        datetested == other.datetested;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([weight, load, strength, density, refno, age, itested, datetested]);
}

CubetestStruct createCubetestStruct({
  double? weight,
  double? load,
  double? strength,
  double? density,
  int? refno,
  int? age,
  bool? itested,
  DateTime? datetested,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CubetestStruct(
      weight: weight,
      load: load,
      strength: strength,
      density: density,
      refno: refno,
      age: age,
      itested: itested,
      datetested: datetested,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CubetestStruct? updateCubetestStruct(
  CubetestStruct? cubetest, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cubetest
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCubetestStructData(
  Map<String, dynamic> firestoreData,
  CubetestStruct? cubetest,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cubetest == null) {
    return;
  }
  if (cubetest.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && cubetest.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cubetestData = getCubetestFirestoreData(cubetest, forFieldValue);
  final nestedData = cubetestData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cubetest.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCubetestFirestoreData(
  CubetestStruct? cubetest, [
  bool forFieldValue = false,
]) {
  if (cubetest == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cubetest.toMap());

  // Add any Firestore field values
  cubetest.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCubetestListFirestoreData(
  List<CubetestStruct>? cubetests,
) =>
    cubetests?.map((e) => getCubetestFirestoreData(e, true)).toList() ?? [];
