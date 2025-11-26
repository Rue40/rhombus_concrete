// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/grenx_main/grenx_main_util.dart';

class ClientsStruct extends FFFirebaseStruct {
  ClientsStruct({
    List<SamplenamexStruct>? client,
    DateTime? date,
    String? grade,
    String? sampleString,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _client = client,
        _date = date,
        _grade = grade,
        _sampleString = sampleString,
        super(firestoreUtilData);

  // "client" field.
  List<SamplenamexStruct>? _client;
  List<SamplenamexStruct> get client => _client ?? const [];
  set client(List<SamplenamexStruct>? val) => _client = val;

  void updateClient(Function(List<SamplenamexStruct>) updateFn) {
    updateFn(_client ??= []);
  }

  bool hasClient() => _client != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "grade" field.
  String? _grade;
  String get grade => _grade ?? '';
  set grade(String? val) => _grade = val;

  bool hasGrade() => _grade != null;

  // "SampleString" field.
  String? _sampleString;
  String get sampleString => _sampleString ?? '';
  set sampleString(String? val) => _sampleString = val;

  bool hasSampleString() => _sampleString != null;

  static ClientsStruct fromMap(Map<String, dynamic> data) => ClientsStruct(
        client: getStructList(
          data['client'],
          SamplenamexStruct.fromMap,
        ),
        date: data['date'] as DateTime?,
        grade: data['grade'] as String?,
        sampleString: data['SampleString'] as String?,
      );

  static ClientsStruct? maybeFromMap(dynamic data) =>
      data is Map ? ClientsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'client': _client?.map((e) => e.toMap()).toList(),
        'date': _date,
        'grade': _grade,
        'SampleString': _sampleString,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'client': serializeParam(
          _client,
          ParamType.DataStruct,
          isList: true,
        ),
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'grade': serializeParam(
          _grade,
          ParamType.String,
        ),
        'SampleString': serializeParam(
          _sampleString,
          ParamType.String,
        ),
      }.withoutNulls;

  static ClientsStruct fromSerializableMap(Map<String, dynamic> data) =>
      ClientsStruct(
        client: deserializeStructParam<SamplenamexStruct>(
          data['client'],
          ParamType.DataStruct,
          true,
          structBuilder: SamplenamexStruct.fromSerializableMap,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        grade: deserializeParam(
          data['grade'],
          ParamType.String,
          false,
        ),
        sampleString: deserializeParam(
          data['SampleString'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ClientsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ClientsStruct &&
        listEquality.equals(client, other.client) &&
        date == other.date &&
        grade == other.grade &&
        sampleString == other.sampleString;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([client, date, grade, sampleString]);
}

ClientsStruct createClientsStruct({
  DateTime? date,
  String? grade,
  String? sampleString,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ClientsStruct(
      date: date,
      grade: grade,
      sampleString: sampleString,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ClientsStruct? updateClientsStruct(
  ClientsStruct? clients, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    clients
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addClientsStructData(
  Map<String, dynamic> firestoreData,
  ClientsStruct? clients,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (clients == null) {
    return;
  }
  if (clients.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && clients.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final clientsData = getClientsFirestoreData(clients, forFieldValue);
  final nestedData = clientsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = clients.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getClientsFirestoreData(
  ClientsStruct? clients, [
  bool forFieldValue = false,
]) {
  if (clients == null) {
    return {};
  }
  final firestoreData = mapToFirestore(clients.toMap());

  // Add any Firestore field values
  clients.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getClientsListFirestoreData(
  List<ClientsStruct>? clientss,
) =>
    clientss?.map((e) => getClientsFirestoreData(e, true)).toList() ?? [];
