// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class CubegolobalstateStruct extends FFFirebaseStruct {
  CubegolobalstateStruct({
    int? ref,
    int? sample,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _ref = ref,
        _sample = sample,
        super(firestoreUtilData);

  // "Ref" field.
  int? _ref;
  int get ref => _ref ?? 0;
  set ref(int? val) => _ref = val;

  void incrementRef(int amount) => ref = ref + amount;

  bool hasRef() => _ref != null;

  // "Sample" field.
  int? _sample;
  int get sample => _sample ?? 0;
  set sample(int? val) => _sample = val;

  void incrementSample(int amount) => sample = sample + amount;

  bool hasSample() => _sample != null;

  static CubegolobalstateStruct fromMap(Map<String, dynamic> data) =>
      CubegolobalstateStruct(
        ref: castToType<int>(data['Ref']),
        sample: castToType<int>(data['Sample']),
      );

  static CubegolobalstateStruct? maybeFromMap(dynamic data) => data is Map
      ? CubegolobalstateStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Ref': _ref,
        'Sample': _sample,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Ref': serializeParam(
          _ref,
          ParamType.int,
        ),
        'Sample': serializeParam(
          _sample,
          ParamType.int,
        ),
      }.withoutNulls;

  static CubegolobalstateStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CubegolobalstateStruct(
        ref: deserializeParam(
          data['Ref'],
          ParamType.int,
          false,
        ),
        sample: deserializeParam(
          data['Sample'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'CubegolobalstateStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CubegolobalstateStruct &&
        ref == other.ref &&
        sample == other.sample;
  }

  @override
  int get hashCode => const ListEquality().hash([ref, sample]);
}

CubegolobalstateStruct createCubegolobalstateStruct({
  int? ref,
  int? sample,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CubegolobalstateStruct(
      ref: ref,
      sample: sample,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CubegolobalstateStruct? updateCubegolobalstateStruct(
  CubegolobalstateStruct? cubegolobalstate, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cubegolobalstate
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCubegolobalstateStructData(
  Map<String, dynamic> firestoreData,
  CubegolobalstateStruct? cubegolobalstate,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cubegolobalstate == null) {
    return;
  }
  if (cubegolobalstate.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && cubegolobalstate.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cubegolobalstateData =
      getCubegolobalstateFirestoreData(cubegolobalstate, forFieldValue);
  final nestedData =
      cubegolobalstateData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cubegolobalstate.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCubegolobalstateFirestoreData(
  CubegolobalstateStruct? cubegolobalstate, [
  bool forFieldValue = false,
]) {
  if (cubegolobalstate == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cubegolobalstate.toMap());

  // Add any Firestore field values
  cubegolobalstate.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCubegolobalstateListFirestoreData(
  List<CubegolobalstateStruct>? cubegolobalstates,
) =>
    cubegolobalstates
        ?.map((e) => getCubegolobalstateFirestoreData(e, true))
        .toList() ??
    [];
