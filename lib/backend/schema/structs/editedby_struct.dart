// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/grenx_main/grenx_main_util.dart';

class EditedbyStruct extends FFFirebaseStruct {
  EditedbyStruct({
    String? name,
    String? profilepic,
    DateTime? time,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _profilepic = profilepic,
        _time = time,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "profilepic" field.
  String? _profilepic;
  String get profilepic => _profilepic ?? '';
  set profilepic(String? val) => _profilepic = val;

  bool hasProfilepic() => _profilepic != null;

  // "time" field.
  DateTime? _time;
  DateTime? get time => _time;
  set time(DateTime? val) => _time = val;

  bool hasTime() => _time != null;

  static EditedbyStruct fromMap(Map<String, dynamic> data) => EditedbyStruct(
        name: data['name'] as String?,
        profilepic: data['profilepic'] as String?,
        time: data['time'] as DateTime?,
      );

  static EditedbyStruct? maybeFromMap(dynamic data) =>
      data is Map ? EditedbyStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'profilepic': _profilepic,
        'time': _time,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'profilepic': serializeParam(
          _profilepic,
          ParamType.String,
        ),
        'time': serializeParam(
          _time,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static EditedbyStruct fromSerializableMap(Map<String, dynamic> data) =>
      EditedbyStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        profilepic: deserializeParam(
          data['profilepic'],
          ParamType.String,
          false,
        ),
        time: deserializeParam(
          data['time'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'EditedbyStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EditedbyStruct &&
        name == other.name &&
        profilepic == other.profilepic &&
        time == other.time;
  }

  @override
  int get hashCode => const ListEquality().hash([name, profilepic, time]);
}

EditedbyStruct createEditedbyStruct({
  String? name,
  String? profilepic,
  DateTime? time,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EditedbyStruct(
      name: name,
      profilepic: profilepic,
      time: time,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EditedbyStruct? updateEditedbyStruct(
  EditedbyStruct? editedby, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    editedby
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEditedbyStructData(
  Map<String, dynamic> firestoreData,
  EditedbyStruct? editedby,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (editedby == null) {
    return;
  }
  if (editedby.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && editedby.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final editedbyData = getEditedbyFirestoreData(editedby, forFieldValue);
  final nestedData = editedbyData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = editedby.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEditedbyFirestoreData(
  EditedbyStruct? editedby, [
  bool forFieldValue = false,
]) {
  if (editedby == null) {
    return {};
  }
  final firestoreData = mapToFirestore(editedby.toMap());

  // Add any Firestore field values
  editedby.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEditedbyListFirestoreData(
  List<EditedbyStruct>? editedbys,
) =>
    editedbys?.map((e) => getEditedbyFirestoreData(e, true)).toList() ?? [];
