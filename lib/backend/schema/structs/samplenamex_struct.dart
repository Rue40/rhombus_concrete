// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class SamplenamexStruct extends FFFirebaseStruct {
  SamplenamexStruct({
    String? location,
    String? castpoint,
    String? client,
    String? samplename,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _location = location,
        _castpoint = castpoint,
        _client = client,
        _samplename = samplename,
        super(firestoreUtilData);

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  set location(String? val) => _location = val;

  bool hasLocation() => _location != null;

  // "castpoint" field.
  String? _castpoint;
  String get castpoint => _castpoint ?? '';
  set castpoint(String? val) => _castpoint = val;

  bool hasCastpoint() => _castpoint != null;

  // "client" field.
  String? _client;
  String get client => _client ?? '';
  set client(String? val) => _client = val;

  bool hasClient() => _client != null;

  // "samplename" field.
  String? _samplename;
  String get samplename => _samplename ?? '';
  set samplename(String? val) => _samplename = val;

  bool hasSamplename() => _samplename != null;

  static SamplenamexStruct fromMap(Map<String, dynamic> data) =>
      SamplenamexStruct(
        location: data['location'] as String?,
        castpoint: data['castpoint'] as String?,
        client: data['client'] as String?,
        samplename: data['samplename'] as String?,
      );

  static SamplenamexStruct? maybeFromMap(dynamic data) => data is Map
      ? SamplenamexStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'location': _location,
        'castpoint': _castpoint,
        'client': _client,
        'samplename': _samplename,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'location': serializeParam(
          _location,
          ParamType.String,
        ),
        'castpoint': serializeParam(
          _castpoint,
          ParamType.String,
        ),
        'client': serializeParam(
          _client,
          ParamType.String,
        ),
        'samplename': serializeParam(
          _samplename,
          ParamType.String,
        ),
      }.withoutNulls;

  static SamplenamexStruct fromSerializableMap(Map<String, dynamic> data) =>
      SamplenamexStruct(
        location: deserializeParam(
          data['location'],
          ParamType.String,
          false,
        ),
        castpoint: deserializeParam(
          data['castpoint'],
          ParamType.String,
          false,
        ),
        client: deserializeParam(
          data['client'],
          ParamType.String,
          false,
        ),
        samplename: deserializeParam(
          data['samplename'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SamplenamexStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SamplenamexStruct &&
        location == other.location &&
        castpoint == other.castpoint &&
        client == other.client &&
        samplename == other.samplename;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([location, castpoint, client, samplename]);
}

SamplenamexStruct createSamplenamexStruct({
  String? location,
  String? castpoint,
  String? client,
  String? samplename,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SamplenamexStruct(
      location: location,
      castpoint: castpoint,
      client: client,
      samplename: samplename,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SamplenamexStruct? updateSamplenamexStruct(
  SamplenamexStruct? samplenamex, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    samplenamex
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSamplenamexStructData(
  Map<String, dynamic> firestoreData,
  SamplenamexStruct? samplenamex,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (samplenamex == null) {
    return;
  }
  if (samplenamex.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && samplenamex.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final samplenamexData =
      getSamplenamexFirestoreData(samplenamex, forFieldValue);
  final nestedData =
      samplenamexData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = samplenamex.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSamplenamexFirestoreData(
  SamplenamexStruct? samplenamex, [
  bool forFieldValue = false,
]) {
  if (samplenamex == null) {
    return {};
  }
  final firestoreData = mapToFirestore(samplenamex.toMap());

  // Add any Firestore field values
  samplenamex.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSamplenamexListFirestoreData(
  List<SamplenamexStruct>? samplenamexs,
) =>
    samplenamexs?.map((e) => getSamplenamexFirestoreData(e, true)).toList() ??
    [];
