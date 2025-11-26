import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/grenx_main/grenx_main_util.dart';

class CubesstateRecord extends FirestoreRecord {
  CubesstateRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "cubeRefState" field.
  int? _cubeRefState;
  int get cubeRefState => _cubeRefState ?? 0;
  bool hasCubeRefState() => _cubeRefState != null;

  // "sampleState" field.
  int? _sampleState;
  int get sampleState => _sampleState ?? 0;
  bool hasSampleState() => _sampleState != null;

  // "timeCreated" field.
  DateTime? _timeCreated;
  DateTime? get timeCreated => _timeCreated;
  bool hasTimeCreated() => _timeCreated != null;

  void _initializeFields() {
    _cubeRefState = castToType<int>(snapshotData['cubeRefState']);
    _sampleState = castToType<int>(snapshotData['sampleState']);
    _timeCreated = snapshotData['timeCreated'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cubesstate');

  static Stream<CubesstateRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CubesstateRecord.fromSnapshot(s));

  static Future<CubesstateRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CubesstateRecord.fromSnapshot(s));

  static CubesstateRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CubesstateRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CubesstateRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CubesstateRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CubesstateRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CubesstateRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCubesstateRecordData({
  int? cubeRefState,
  int? sampleState,
  DateTime? timeCreated,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'cubeRefState': cubeRefState,
      'sampleState': sampleState,
      'timeCreated': timeCreated,
    }.withoutNulls,
  );

  return firestoreData;
}

class CubesstateRecordDocumentEquality implements Equality<CubesstateRecord> {
  const CubesstateRecordDocumentEquality();

  @override
  bool equals(CubesstateRecord? e1, CubesstateRecord? e2) {
    return e1?.cubeRefState == e2?.cubeRefState &&
        e1?.sampleState == e2?.sampleState &&
        e1?.timeCreated == e2?.timeCreated;
  }

  @override
  int hash(CubesstateRecord? e) => const ListEquality()
      .hash([e?.cubeRefState, e?.sampleState, e?.timeCreated]);

  @override
  bool isValidKey(Object? o) => o is CubesstateRecord;
}
