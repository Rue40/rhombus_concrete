// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class FetchStruct extends FFFirebaseStruct {
  FetchStruct({
    int? tab,
    int? max,
    int? oldint,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _tab = tab,
        _max = max,
        _oldint = oldint,
        super(firestoreUtilData);

  // "tab" field.
  int? _tab;
  int get tab => _tab ?? 0;
  set tab(int? val) => _tab = val;

  void incrementTab(int amount) => tab = tab + amount;

  bool hasTab() => _tab != null;

  // "max" field.
  int? _max;
  int get max => _max ?? 0;
  set max(int? val) => _max = val;

  void incrementMax(int amount) => max = max + amount;

  bool hasMax() => _max != null;

  // "oldint" field.
  int? _oldint;
  int get oldint => _oldint ?? 0;
  set oldint(int? val) => _oldint = val;

  void incrementOldint(int amount) => oldint = oldint + amount;

  bool hasOldint() => _oldint != null;

  static FetchStruct fromMap(Map<String, dynamic> data) => FetchStruct(
        tab: castToType<int>(data['tab']),
        max: castToType<int>(data['max']),
        oldint: castToType<int>(data['oldint']),
      );

  static FetchStruct? maybeFromMap(dynamic data) =>
      data is Map ? FetchStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'tab': _tab,
        'max': _max,
        'oldint': _oldint,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'tab': serializeParam(
          _tab,
          ParamType.int,
        ),
        'max': serializeParam(
          _max,
          ParamType.int,
        ),
        'oldint': serializeParam(
          _oldint,
          ParamType.int,
        ),
      }.withoutNulls;

  static FetchStruct fromSerializableMap(Map<String, dynamic> data) =>
      FetchStruct(
        tab: deserializeParam(
          data['tab'],
          ParamType.int,
          false,
        ),
        max: deserializeParam(
          data['max'],
          ParamType.int,
          false,
        ),
        oldint: deserializeParam(
          data['oldint'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FetchStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FetchStruct &&
        tab == other.tab &&
        max == other.max &&
        oldint == other.oldint;
  }

  @override
  int get hashCode => const ListEquality().hash([tab, max, oldint]);
}

FetchStruct createFetchStruct({
  int? tab,
  int? max,
  int? oldint,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    FetchStruct(
      tab: tab,
      max: max,
      oldint: oldint,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

FetchStruct? updateFetchStruct(
  FetchStruct? fetch, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    fetch
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addFetchStructData(
  Map<String, dynamic> firestoreData,
  FetchStruct? fetch,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (fetch == null) {
    return;
  }
  if (fetch.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && fetch.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final fetchData = getFetchFirestoreData(fetch, forFieldValue);
  final nestedData = fetchData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = fetch.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getFetchFirestoreData(
  FetchStruct? fetch, [
  bool forFieldValue = false,
]) {
  if (fetch == null) {
    return {};
  }
  final firestoreData = mapToFirestore(fetch.toMap());

  // Add any Firestore field values
  fetch.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getFetchListFirestoreData(
  List<FetchStruct>? fetchs,
) =>
    fetchs?.map((e) => getFetchFirestoreData(e, true)).toList() ?? [];
