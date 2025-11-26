// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class StrengthStruct extends FFFirebaseStruct {
  StrengthStruct({
    double? cStrength,
    double? exStrength,
    bool? isPassed,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _cStrength = cStrength,
        _exStrength = exStrength,
        _isPassed = isPassed,
        super(firestoreUtilData);

  // "cStrength" field.
  double? _cStrength;
  double get cStrength => _cStrength ?? 0.0;
  set cStrength(double? val) => _cStrength = val;

  void incrementCStrength(double amount) => cStrength = cStrength + amount;

  bool hasCStrength() => _cStrength != null;

  // "exStrength" field.
  double? _exStrength;
  double get exStrength => _exStrength ?? 0.0;
  set exStrength(double? val) => _exStrength = val;

  void incrementExStrength(double amount) => exStrength = exStrength + amount;

  bool hasExStrength() => _exStrength != null;

  // "isPassed" field.
  bool? _isPassed;
  bool get isPassed => _isPassed ?? false;
  set isPassed(bool? val) => _isPassed = val;

  bool hasIsPassed() => _isPassed != null;

  static StrengthStruct fromMap(Map<String, dynamic> data) => StrengthStruct(
        cStrength: castToType<double>(data['cStrength']),
        exStrength: castToType<double>(data['exStrength']),
        isPassed: data['isPassed'] as bool?,
      );

  static StrengthStruct? maybeFromMap(dynamic data) =>
      data is Map ? StrengthStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'cStrength': _cStrength,
        'exStrength': _exStrength,
        'isPassed': _isPassed,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'cStrength': serializeParam(
          _cStrength,
          ParamType.double,
        ),
        'exStrength': serializeParam(
          _exStrength,
          ParamType.double,
        ),
        'isPassed': serializeParam(
          _isPassed,
          ParamType.bool,
        ),
      }.withoutNulls;

  static StrengthStruct fromSerializableMap(Map<String, dynamic> data) =>
      StrengthStruct(
        cStrength: deserializeParam(
          data['cStrength'],
          ParamType.double,
          false,
        ),
        exStrength: deserializeParam(
          data['exStrength'],
          ParamType.double,
          false,
        ),
        isPassed: deserializeParam(
          data['isPassed'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'StrengthStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is StrengthStruct &&
        cStrength == other.cStrength &&
        exStrength == other.exStrength &&
        isPassed == other.isPassed;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([cStrength, exStrength, isPassed]);
}

StrengthStruct createStrengthStruct({
  double? cStrength,
  double? exStrength,
  bool? isPassed,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    StrengthStruct(
      cStrength: cStrength,
      exStrength: exStrength,
      isPassed: isPassed,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

StrengthStruct? updateStrengthStruct(
  StrengthStruct? strength, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    strength
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addStrengthStructData(
  Map<String, dynamic> firestoreData,
  StrengthStruct? strength,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (strength == null) {
    return;
  }
  if (strength.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && strength.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final strengthData = getStrengthFirestoreData(strength, forFieldValue);
  final nestedData = strengthData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = strength.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getStrengthFirestoreData(
  StrengthStruct? strength, [
  bool forFieldValue = false,
]) {
  if (strength == null) {
    return {};
  }
  final firestoreData = mapToFirestore(strength.toMap());

  // Add any Firestore field values
  strength.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getStrengthListFirestoreData(
  List<StrengthStruct>? strengths,
) =>
    strengths?.map((e) => getStrengthFirestoreData(e, true)).toList() ?? [];
