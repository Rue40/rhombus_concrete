// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class RefIntervalStruct extends FFFirebaseStruct {
  RefIntervalStruct({
    int? oldref,
    int? newref,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _oldref = oldref,
        _newref = newref,
        super(firestoreUtilData);

  // "oldref" field.
  int? _oldref;
  int get oldref => _oldref ?? 0;
  set oldref(int? val) => _oldref = val;

  void incrementOldref(int amount) => oldref = oldref + amount;

  bool hasOldref() => _oldref != null;

  // "newref" field.
  int? _newref;
  int get newref => _newref ?? 0;
  set newref(int? val) => _newref = val;

  void incrementNewref(int amount) => newref = newref + amount;

  bool hasNewref() => _newref != null;

  static RefIntervalStruct fromMap(Map<String, dynamic> data) =>
      RefIntervalStruct(
        oldref: castToType<int>(data['oldref']),
        newref: castToType<int>(data['newref']),
      );

  static RefIntervalStruct? maybeFromMap(dynamic data) => data is Map
      ? RefIntervalStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'oldref': _oldref,
        'newref': _newref,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'oldref': serializeParam(
          _oldref,
          ParamType.int,
        ),
        'newref': serializeParam(
          _newref,
          ParamType.int,
        ),
      }.withoutNulls;

  static RefIntervalStruct fromSerializableMap(Map<String, dynamic> data) =>
      RefIntervalStruct(
        oldref: deserializeParam(
          data['oldref'],
          ParamType.int,
          false,
        ),
        newref: deserializeParam(
          data['newref'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'RefIntervalStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RefIntervalStruct &&
        oldref == other.oldref &&
        newref == other.newref;
  }

  @override
  int get hashCode => const ListEquality().hash([oldref, newref]);
}

RefIntervalStruct createRefIntervalStruct({
  int? oldref,
  int? newref,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RefIntervalStruct(
      oldref: oldref,
      newref: newref,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RefIntervalStruct? updateRefIntervalStruct(
  RefIntervalStruct? refInterval, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    refInterval
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRefIntervalStructData(
  Map<String, dynamic> firestoreData,
  RefIntervalStruct? refInterval,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (refInterval == null) {
    return;
  }
  if (refInterval.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && refInterval.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final refIntervalData =
      getRefIntervalFirestoreData(refInterval, forFieldValue);
  final nestedData =
      refIntervalData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = refInterval.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRefIntervalFirestoreData(
  RefIntervalStruct? refInterval, [
  bool forFieldValue = false,
]) {
  if (refInterval == null) {
    return {};
  }
  final firestoreData = mapToFirestore(refInterval.toMap());

  // Add any Firestore field values
  refInterval.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRefIntervalListFirestoreData(
  List<RefIntervalStruct>? refIntervals,
) =>
    refIntervals?.map((e) => getRefIntervalFirestoreData(e, true)).toList() ??
    [];
