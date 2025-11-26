// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class TestStateStruct extends FFFirebaseStruct {
  TestStateStruct({
    int? ref,
    bool? istested,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _ref = ref,
        _istested = istested,
        super(firestoreUtilData);

  // "ref" field.
  int? _ref;
  int get ref => _ref ?? 0;
  set ref(int? val) => _ref = val;

  void incrementRef(int amount) => ref = ref + amount;

  bool hasRef() => _ref != null;

  // "istested" field.
  bool? _istested;
  bool get istested => _istested ?? false;
  set istested(bool? val) => _istested = val;

  bool hasIstested() => _istested != null;

  static TestStateStruct fromMap(Map<String, dynamic> data) => TestStateStruct(
        ref: castToType<int>(data['ref']),
        istested: data['istested'] as bool?,
      );

  static TestStateStruct? maybeFromMap(dynamic data) => data is Map
      ? TestStateStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'ref': _ref,
        'istested': _istested,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ref': serializeParam(
          _ref,
          ParamType.int,
        ),
        'istested': serializeParam(
          _istested,
          ParamType.bool,
        ),
      }.withoutNulls;

  static TestStateStruct fromSerializableMap(Map<String, dynamic> data) =>
      TestStateStruct(
        ref: deserializeParam(
          data['ref'],
          ParamType.int,
          false,
        ),
        istested: deserializeParam(
          data['istested'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'TestStateStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TestStateStruct &&
        ref == other.ref &&
        istested == other.istested;
  }

  @override
  int get hashCode => const ListEquality().hash([ref, istested]);
}

TestStateStruct createTestStateStruct({
  int? ref,
  bool? istested,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TestStateStruct(
      ref: ref,
      istested: istested,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TestStateStruct? updateTestStateStruct(
  TestStateStruct? testState, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    testState
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTestStateStructData(
  Map<String, dynamic> firestoreData,
  TestStateStruct? testState,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (testState == null) {
    return;
  }
  if (testState.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && testState.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final testStateData = getTestStateFirestoreData(testState, forFieldValue);
  final nestedData = testStateData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = testState.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTestStateFirestoreData(
  TestStateStruct? testState, [
  bool forFieldValue = false,
]) {
  if (testState == null) {
    return {};
  }
  final firestoreData = mapToFirestore(testState.toMap());

  // Add any Firestore field values
  testState.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTestStateListFirestoreData(
  List<TestStateStruct>? testStates,
) =>
    testStates?.map((e) => getTestStateFirestoreData(e, true)).toList() ?? [];
