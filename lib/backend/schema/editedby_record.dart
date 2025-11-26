import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/grenx_main/grenx_main_util.dart';

class EditedbyRecord extends FirestoreRecord {
  EditedbyRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "editedby" field.
  List<EditedbyStruct>? _editedby;
  List<EditedbyStruct> get editedby => _editedby ?? const [];
  bool hasEditedby() => _editedby != null;

  void _initializeFields() {
    _editedby = getStructList(
      snapshotData['editedby'],
      EditedbyStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('editedby');

  static Stream<EditedbyRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EditedbyRecord.fromSnapshot(s));

  static Future<EditedbyRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EditedbyRecord.fromSnapshot(s));

  static EditedbyRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EditedbyRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EditedbyRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EditedbyRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EditedbyRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EditedbyRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEditedbyRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class EditedbyRecordDocumentEquality implements Equality<EditedbyRecord> {
  const EditedbyRecordDocumentEquality();

  @override
  bool equals(EditedbyRecord? e1, EditedbyRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.editedby, e2?.editedby);
  }

  @override
  int hash(EditedbyRecord? e) => const ListEquality().hash([e?.editedby]);

  @override
  bool isValidKey(Object? o) => o is EditedbyRecord;
}
