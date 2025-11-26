import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/grenx_main/grenx_main_util.dart';

class ConcreteCubesRecord extends FirestoreRecord {
  ConcreteCubesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "CubeRef" field.
  int? _cubeRef;
  int get cubeRef => _cubeRef ?? 0;
  bool hasCubeRef() => _cubeRef != null;

  // "GradeOfConcrete" field.
  String? _gradeOfConcrete;
  String get gradeOfConcrete => _gradeOfConcrete ?? '';
  bool hasGradeOfConcrete() => _gradeOfConcrete != null;

  // "DateTested" field.
  DateTime? _dateTested;
  DateTime? get dateTested => _dateTested;
  bool hasDateTested() => _dateTested != null;

  // "AgeDays" field.
  int? _ageDays;
  int get ageDays => _ageDays ?? 0;
  bool hasAgeDays() => _ageDays != null;

  // "Dimensions" field.
  String? _dimensions;
  String get dimensions => _dimensions ?? '';
  bool hasDimensions() => _dimensions != null;

  // "SlumpMm" field.
  int? _slumpMm;
  int get slumpMm => _slumpMm ?? 0;
  bool hasSlumpMm() => _slumpMm != null;

  // "Remarks" field.
  String? _remarks;
  String get remarks => _remarks ?? '';
  bool hasRemarks() => _remarks != null;

  // "DateCasted" field.
  DateTime? _dateCasted;
  DateTime? get dateCasted => _dateCasted;
  bool hasDateCasted() => _dateCasted != null;

  // "sample" field.
  int? _sample;
  int get sample => _sample ?? 0;
  bool hasSample() => _sample != null;

  // "tested" field.
  bool? _tested;
  bool get tested => _tested ?? false;
  bool hasTested() => _tested != null;

  // "CompressiveStrengthNmm2" field.
  double? _compressiveStrengthNmm2;
  double get compressiveStrengthNmm2 => _compressiveStrengthNmm2 ?? 0.0;
  bool hasCompressiveStrengthNmm2() => _compressiveStrengthNmm2 != null;

  // "DensityKgPerM3" field.
  double? _densityKgPerM3;
  double get densityKgPerM3 => _densityKgPerM3 ?? 0.0;
  bool hasDensityKgPerM3() => _densityKgPerM3 != null;

  // "clientdetails" field.
  List<SamplenamexStruct>? _clientdetails;
  List<SamplenamexStruct> get clientdetails => _clientdetails ?? const [];
  bool hasClientdetails() => _clientdetails != null;

  // "samplestring" field.
  String? _samplestring;
  String get samplestring => _samplestring ?? '';
  bool hasSamplestring() => _samplestring != null;

  // "LoadAtFailureKn" field.
  double? _loadAtFailureKn;
  double get loadAtFailureKn => _loadAtFailureKn ?? 0.0;
  bool hasLoadAtFailureKn() => _loadAtFailureKn != null;

  // "editedby" field.
  EditedbyStruct? _editedby;
  EditedbyStruct get editedby => _editedby ?? EditedbyStruct();
  bool hasEditedby() => _editedby != null;

  // "WeightInAirGrams" field.
  double? _weightInAirGrams;
  double get weightInAirGrams => _weightInAirGrams ?? 0.0;
  bool hasWeightInAirGrams() => _weightInAirGrams != null;

  // "Location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  void _initializeFields() {
    _cubeRef = castToType<int>(snapshotData['CubeRef']);
    _gradeOfConcrete = snapshotData['GradeOfConcrete'] as String?;
    _dateTested = snapshotData['DateTested'] as DateTime?;
    _ageDays = castToType<int>(snapshotData['AgeDays']);
    _dimensions = snapshotData['Dimensions'] as String?;
    _slumpMm = castToType<int>(snapshotData['SlumpMm']);
    _remarks = snapshotData['Remarks'] as String?;
    _dateCasted = snapshotData['DateCasted'] as DateTime?;
    _sample = castToType<int>(snapshotData['sample']);
    _tested = snapshotData['tested'] as bool?;
    _compressiveStrengthNmm2 =
        castToType<double>(snapshotData['CompressiveStrengthNmm2']);
    _densityKgPerM3 = castToType<double>(snapshotData['DensityKgPerM3']);
    _clientdetails = getStructList(
      snapshotData['clientdetails'],
      SamplenamexStruct.fromMap,
    );
    _samplestring = snapshotData['samplestring'] as String?;
    _loadAtFailureKn = castToType<double>(snapshotData['LoadAtFailureKn']);
    _editedby = snapshotData['editedby'] is EditedbyStruct
        ? snapshotData['editedby']
        : EditedbyStruct.maybeFromMap(snapshotData['editedby']);
    _weightInAirGrams = castToType<double>(snapshotData['WeightInAirGrams']);
    _location = snapshotData['Location'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('concreteCubes');

  static Stream<ConcreteCubesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ConcreteCubesRecord.fromSnapshot(s));

  static Future<ConcreteCubesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ConcreteCubesRecord.fromSnapshot(s));

  static ConcreteCubesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ConcreteCubesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ConcreteCubesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ConcreteCubesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ConcreteCubesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ConcreteCubesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createConcreteCubesRecordData({
  int? cubeRef,
  String? gradeOfConcrete,
  DateTime? dateTested,
  int? ageDays,
  String? dimensions,
  int? slumpMm,
  String? remarks,
  DateTime? dateCasted,
  int? sample,
  bool? tested,
  double? compressiveStrengthNmm2,
  double? densityKgPerM3,
  String? samplestring,
  double? loadAtFailureKn,
  EditedbyStruct? editedby,
  double? weightInAirGrams,
  String? location,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'CubeRef': cubeRef,
      'GradeOfConcrete': gradeOfConcrete,
      'DateTested': dateTested,
      'AgeDays': ageDays,
      'Dimensions': dimensions,
      'SlumpMm': slumpMm,
      'Remarks': remarks,
      'DateCasted': dateCasted,
      'sample': sample,
      'tested': tested,
      'CompressiveStrengthNmm2': compressiveStrengthNmm2,
      'DensityKgPerM3': densityKgPerM3,
      'samplestring': samplestring,
      'LoadAtFailureKn': loadAtFailureKn,
      'editedby': EditedbyStruct().toMap(),
      'WeightInAirGrams': weightInAirGrams,
      'Location': location,
    }.withoutNulls,
  );

  // Handle nested data for "editedby" field.
  addEditedbyStructData(firestoreData, editedby, 'editedby');

  return firestoreData;
}

class ConcreteCubesRecordDocumentEquality
    implements Equality<ConcreteCubesRecord> {
  const ConcreteCubesRecordDocumentEquality();

  @override
  bool equals(ConcreteCubesRecord? e1, ConcreteCubesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.cubeRef == e2?.cubeRef &&
        e1?.gradeOfConcrete == e2?.gradeOfConcrete &&
        e1?.dateTested == e2?.dateTested &&
        e1?.ageDays == e2?.ageDays &&
        e1?.dimensions == e2?.dimensions &&
        e1?.slumpMm == e2?.slumpMm &&
        e1?.remarks == e2?.remarks &&
        e1?.dateCasted == e2?.dateCasted &&
        e1?.sample == e2?.sample &&
        e1?.tested == e2?.tested &&
        e1?.compressiveStrengthNmm2 == e2?.compressiveStrengthNmm2 &&
        e1?.densityKgPerM3 == e2?.densityKgPerM3 &&
        listEquality.equals(e1?.clientdetails, e2?.clientdetails) &&
        e1?.samplestring == e2?.samplestring &&
        e1?.loadAtFailureKn == e2?.loadAtFailureKn &&
        e1?.editedby == e2?.editedby &&
        e1?.weightInAirGrams == e2?.weightInAirGrams &&
        e1?.location == e2?.location;
  }

  @override
  int hash(ConcreteCubesRecord? e) => const ListEquality().hash([
        e?.cubeRef,
        e?.gradeOfConcrete,
        e?.dateTested,
        e?.ageDays,
        e?.dimensions,
        e?.slumpMm,
        e?.remarks,
        e?.dateCasted,
        e?.sample,
        e?.tested,
        e?.compressiveStrengthNmm2,
        e?.densityKgPerM3,
        e?.clientdetails,
        e?.samplestring,
        e?.loadAtFailureKn,
        e?.editedby,
        e?.weightInAirGrams,
        e?.location
      ]);

  @override
  bool isValidKey(Object? o) => o is ConcreteCubesRecord;
}
