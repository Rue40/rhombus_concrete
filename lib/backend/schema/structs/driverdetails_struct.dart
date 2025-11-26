// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class DriverdetailsStruct extends FFFirebaseStruct {
  DriverdetailsStruct({
    String? driversName,
    String? regno,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _driversName = driversName,
        _regno = regno,
        super(firestoreUtilData);

  // "driversName" field.
  String? _driversName;
  String get driversName => _driversName ?? '';
  set driversName(String? val) => _driversName = val;

  bool hasDriversName() => _driversName != null;

  // "regno" field.
  String? _regno;
  String get regno => _regno ?? '';
  set regno(String? val) => _regno = val;

  bool hasRegno() => _regno != null;

  static DriverdetailsStruct fromMap(Map<String, dynamic> data) =>
      DriverdetailsStruct(
        driversName: data['driversName'] as String?,
        regno: data['regno'] as String?,
      );

  static DriverdetailsStruct? maybeFromMap(dynamic data) => data is Map
      ? DriverdetailsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'driversName': _driversName,
        'regno': _regno,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'driversName': serializeParam(
          _driversName,
          ParamType.String,
        ),
        'regno': serializeParam(
          _regno,
          ParamType.String,
        ),
      }.withoutNulls;

  static DriverdetailsStruct fromSerializableMap(Map<String, dynamic> data) =>
      DriverdetailsStruct(
        driversName: deserializeParam(
          data['driversName'],
          ParamType.String,
          false,
        ),
        regno: deserializeParam(
          data['regno'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DriverdetailsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DriverdetailsStruct &&
        driversName == other.driversName &&
        regno == other.regno;
  }

  @override
  int get hashCode => const ListEquality().hash([driversName, regno]);
}

DriverdetailsStruct createDriverdetailsStruct({
  String? driversName,
  String? regno,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DriverdetailsStruct(
      driversName: driversName,
      regno: regno,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DriverdetailsStruct? updateDriverdetailsStruct(
  DriverdetailsStruct? driverdetails, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    driverdetails
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDriverdetailsStructData(
  Map<String, dynamic> firestoreData,
  DriverdetailsStruct? driverdetails,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (driverdetails == null) {
    return;
  }
  if (driverdetails.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && driverdetails.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final driverdetailsData =
      getDriverdetailsFirestoreData(driverdetails, forFieldValue);
  final nestedData =
      driverdetailsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = driverdetails.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDriverdetailsFirestoreData(
  DriverdetailsStruct? driverdetails, [
  bool forFieldValue = false,
]) {
  if (driverdetails == null) {
    return {};
  }
  final firestoreData = mapToFirestore(driverdetails.toMap());

  // Add any Firestore field values
  driverdetails.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDriverdetailsListFirestoreData(
  List<DriverdetailsStruct>? driverdetailss,
) =>
    driverdetailss
        ?.map((e) => getDriverdetailsFirestoreData(e, true))
        .toList() ??
    [];
