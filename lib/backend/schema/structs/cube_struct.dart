// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/grenx_main/grenx_main_util.dart';

class CubeStruct extends FFFirebaseStruct {
  CubeStruct({
    int? cubeRef,
    String? gradeofConcrete,
    DateTime? dateTested,
    int? ageDays,
    String? dimensions,
    String? slumpmm,
    DateTime? datecasted,
    bool? remarks,
    bool? istested,
    List<SamplenamexStruct>? clientlist,
    double? copressedStrength,
    double? expectedStrength,
    int? sample,
    double? weight,
    EditedbyStruct? edited,
    DocumentReference? docref,
    int? indexinlist,
    double? load,
    double? density,
    String? location,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _cubeRef = cubeRef,
        _gradeofConcrete = gradeofConcrete,
        _dateTested = dateTested,
        _ageDays = ageDays,
        _dimensions = dimensions,
        _slumpmm = slumpmm,
        _datecasted = datecasted,
        _remarks = remarks,
        _istested = istested,
        _clientlist = clientlist,
        _copressedStrength = copressedStrength,
        _expectedStrength = expectedStrength,
        _sample = sample,
        _weight = weight,
        _edited = edited,
        _docref = docref,
        _indexinlist = indexinlist,
        _load = load,
        _density = density,
        _location = location,
        super(firestoreUtilData);

  // "cubeRef" field.
  int? _cubeRef;
  int get cubeRef => _cubeRef ?? 0;
  set cubeRef(int? val) => _cubeRef = val;

  void incrementCubeRef(int amount) => cubeRef = cubeRef + amount;

  bool hasCubeRef() => _cubeRef != null;

  // "GradeofConcrete" field.
  String? _gradeofConcrete;
  String get gradeofConcrete => _gradeofConcrete ?? '';
  set gradeofConcrete(String? val) => _gradeofConcrete = val;

  bool hasGradeofConcrete() => _gradeofConcrete != null;

  // "DateTested" field.
  DateTime? _dateTested;
  DateTime? get dateTested => _dateTested;
  set dateTested(DateTime? val) => _dateTested = val;

  bool hasDateTested() => _dateTested != null;

  // "AgeDays" field.
  int? _ageDays;
  int get ageDays => _ageDays ?? 0;
  set ageDays(int? val) => _ageDays = val;

  void incrementAgeDays(int amount) => ageDays = ageDays + amount;

  bool hasAgeDays() => _ageDays != null;

  // "Dimensions" field.
  String? _dimensions;
  String get dimensions => _dimensions ?? '';
  set dimensions(String? val) => _dimensions = val;

  bool hasDimensions() => _dimensions != null;

  // "slumpmm" field.
  String? _slumpmm;
  String get slumpmm => _slumpmm ?? '';
  set slumpmm(String? val) => _slumpmm = val;

  bool hasSlumpmm() => _slumpmm != null;

  // "datecasted" field.
  DateTime? _datecasted;
  DateTime? get datecasted => _datecasted;
  set datecasted(DateTime? val) => _datecasted = val;

  bool hasDatecasted() => _datecasted != null;

  // "remarks" field.
  bool? _remarks;
  bool get remarks => _remarks ?? false;
  set remarks(bool? val) => _remarks = val;

  bool hasRemarks() => _remarks != null;

  // "istested" field.
  bool? _istested;
  bool get istested => _istested ?? false;
  set istested(bool? val) => _istested = val;

  bool hasIstested() => _istested != null;

  // "clientlist" field.
  List<SamplenamexStruct>? _clientlist;
  List<SamplenamexStruct> get clientlist => _clientlist ?? const [];
  set clientlist(List<SamplenamexStruct>? val) => _clientlist = val;

  void updateClientlist(Function(List<SamplenamexStruct>) updateFn) {
    updateFn(_clientlist ??= []);
  }

  bool hasClientlist() => _clientlist != null;

  // "copressedStrength" field.
  double? _copressedStrength;
  double get copressedStrength => _copressedStrength ?? 0.0;
  set copressedStrength(double? val) => _copressedStrength = val;

  void incrementCopressedStrength(double amount) =>
      copressedStrength = copressedStrength + amount;

  bool hasCopressedStrength() => _copressedStrength != null;

  // "expectedStrength" field.
  double? _expectedStrength;
  double get expectedStrength => _expectedStrength ?? 0.0;
  set expectedStrength(double? val) => _expectedStrength = val;

  void incrementExpectedStrength(double amount) =>
      expectedStrength = expectedStrength + amount;

  bool hasExpectedStrength() => _expectedStrength != null;

  // "sample" field.
  int? _sample;
  int get sample => _sample ?? 0;
  set sample(int? val) => _sample = val;

  void incrementSample(int amount) => sample = sample + amount;

  bool hasSample() => _sample != null;

  // "weight" field.
  double? _weight;
  double get weight => _weight ?? 0.0;
  set weight(double? val) => _weight = val;

  void incrementWeight(double amount) => weight = weight + amount;

  bool hasWeight() => _weight != null;

  // "edited" field.
  EditedbyStruct? _edited;
  EditedbyStruct get edited => _edited ?? EditedbyStruct();
  set edited(EditedbyStruct? val) => _edited = val;

  void updateEdited(Function(EditedbyStruct) updateFn) {
    updateFn(_edited ??= EditedbyStruct());
  }

  bool hasEdited() => _edited != null;

  // "docref" field.
  DocumentReference? _docref;
  DocumentReference? get docref => _docref;
  set docref(DocumentReference? val) => _docref = val;

  bool hasDocref() => _docref != null;

  // "indexinlist" field.
  int? _indexinlist;
  int get indexinlist => _indexinlist ?? 0;
  set indexinlist(int? val) => _indexinlist = val;

  void incrementIndexinlist(int amount) => indexinlist = indexinlist + amount;

  bool hasIndexinlist() => _indexinlist != null;

  // "load" field.
  double? _load;
  double get load => _load ?? 0.0;
  set load(double? val) => _load = val;

  void incrementLoad(double amount) => load = load + amount;

  bool hasLoad() => _load != null;

  // "Density" field.
  double? _density;
  double get density => _density ?? 0.0;
  set density(double? val) => _density = val;

  void incrementDensity(double amount) => density = density + amount;

  bool hasDensity() => _density != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  set location(String? val) => _location = val;

  bool hasLocation() => _location != null;

  static CubeStruct fromMap(Map<String, dynamic> data) => CubeStruct(
        cubeRef: castToType<int>(data['cubeRef']),
        gradeofConcrete: data['GradeofConcrete'] as String?,
        dateTested: data['DateTested'] as DateTime?,
        ageDays: castToType<int>(data['AgeDays']),
        dimensions: data['Dimensions'] as String?,
        slumpmm: data['slumpmm'] as String?,
        datecasted: data['datecasted'] as DateTime?,
        remarks: data['remarks'] as bool?,
        istested: data['istested'] as bool?,
        clientlist: getStructList(
          data['clientlist'],
          SamplenamexStruct.fromMap,
        ),
        copressedStrength: castToType<double>(data['copressedStrength']),
        expectedStrength: castToType<double>(data['expectedStrength']),
        sample: castToType<int>(data['sample']),
        weight: castToType<double>(data['weight']),
        edited: data['edited'] is EditedbyStruct
            ? data['edited']
            : EditedbyStruct.maybeFromMap(data['edited']),
        docref: data['docref'] as DocumentReference?,
        indexinlist: castToType<int>(data['indexinlist']),
        load: castToType<double>(data['load']),
        density: castToType<double>(data['Density']),
        location: data['location'] as String?,
      );

  static CubeStruct? maybeFromMap(dynamic data) =>
      data is Map ? CubeStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'cubeRef': _cubeRef,
        'GradeofConcrete': _gradeofConcrete,
        'DateTested': _dateTested,
        'AgeDays': _ageDays,
        'Dimensions': _dimensions,
        'slumpmm': _slumpmm,
        'datecasted': _datecasted,
        'remarks': _remarks,
        'istested': _istested,
        'clientlist': _clientlist?.map((e) => e.toMap()).toList(),
        'copressedStrength': _copressedStrength,
        'expectedStrength': _expectedStrength,
        'sample': _sample,
        'weight': _weight,
        'edited': _edited?.toMap(),
        'docref': _docref,
        'indexinlist': _indexinlist,
        'load': _load,
        'Density': _density,
        'location': _location,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'cubeRef': serializeParam(
          _cubeRef,
          ParamType.int,
        ),
        'GradeofConcrete': serializeParam(
          _gradeofConcrete,
          ParamType.String,
        ),
        'DateTested': serializeParam(
          _dateTested,
          ParamType.DateTime,
        ),
        'AgeDays': serializeParam(
          _ageDays,
          ParamType.int,
        ),
        'Dimensions': serializeParam(
          _dimensions,
          ParamType.String,
        ),
        'slumpmm': serializeParam(
          _slumpmm,
          ParamType.String,
        ),
        'datecasted': serializeParam(
          _datecasted,
          ParamType.DateTime,
        ),
        'remarks': serializeParam(
          _remarks,
          ParamType.bool,
        ),
        'istested': serializeParam(
          _istested,
          ParamType.bool,
        ),
        'clientlist': serializeParam(
          _clientlist,
          ParamType.DataStruct,
          isList: true,
        ),
        'copressedStrength': serializeParam(
          _copressedStrength,
          ParamType.double,
        ),
        'expectedStrength': serializeParam(
          _expectedStrength,
          ParamType.double,
        ),
        'sample': serializeParam(
          _sample,
          ParamType.int,
        ),
        'weight': serializeParam(
          _weight,
          ParamType.double,
        ),
        'edited': serializeParam(
          _edited,
          ParamType.DataStruct,
        ),
        'docref': serializeParam(
          _docref,
          ParamType.DocumentReference,
        ),
        'indexinlist': serializeParam(
          _indexinlist,
          ParamType.int,
        ),
        'load': serializeParam(
          _load,
          ParamType.double,
        ),
        'Density': serializeParam(
          _density,
          ParamType.double,
        ),
        'location': serializeParam(
          _location,
          ParamType.String,
        ),
      }.withoutNulls;

  static CubeStruct fromSerializableMap(Map<String, dynamic> data) =>
      CubeStruct(
        cubeRef: deserializeParam(
          data['cubeRef'],
          ParamType.int,
          false,
        ),
        gradeofConcrete: deserializeParam(
          data['GradeofConcrete'],
          ParamType.String,
          false,
        ),
        dateTested: deserializeParam(
          data['DateTested'],
          ParamType.DateTime,
          false,
        ),
        ageDays: deserializeParam(
          data['AgeDays'],
          ParamType.int,
          false,
        ),
        dimensions: deserializeParam(
          data['Dimensions'],
          ParamType.String,
          false,
        ),
        slumpmm: deserializeParam(
          data['slumpmm'],
          ParamType.String,
          false,
        ),
        datecasted: deserializeParam(
          data['datecasted'],
          ParamType.DateTime,
          false,
        ),
        remarks: deserializeParam(
          data['remarks'],
          ParamType.bool,
          false,
        ),
        istested: deserializeParam(
          data['istested'],
          ParamType.bool,
          false,
        ),
        clientlist: deserializeStructParam<SamplenamexStruct>(
          data['clientlist'],
          ParamType.DataStruct,
          true,
          structBuilder: SamplenamexStruct.fromSerializableMap,
        ),
        copressedStrength: deserializeParam(
          data['copressedStrength'],
          ParamType.double,
          false,
        ),
        expectedStrength: deserializeParam(
          data['expectedStrength'],
          ParamType.double,
          false,
        ),
        sample: deserializeParam(
          data['sample'],
          ParamType.int,
          false,
        ),
        weight: deserializeParam(
          data['weight'],
          ParamType.double,
          false,
        ),
        edited: deserializeStructParam(
          data['edited'],
          ParamType.DataStruct,
          false,
          structBuilder: EditedbyStruct.fromSerializableMap,
        ),
        docref: deserializeParam(
          data['docref'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['concreteCubes'],
        ),
        indexinlist: deserializeParam(
          data['indexinlist'],
          ParamType.int,
          false,
        ),
        load: deserializeParam(
          data['load'],
          ParamType.double,
          false,
        ),
        density: deserializeParam(
          data['Density'],
          ParamType.double,
          false,
        ),
        location: deserializeParam(
          data['location'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CubeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is CubeStruct &&
        cubeRef == other.cubeRef &&
        gradeofConcrete == other.gradeofConcrete &&
        dateTested == other.dateTested &&
        ageDays == other.ageDays &&
        dimensions == other.dimensions &&
        slumpmm == other.slumpmm &&
        datecasted == other.datecasted &&
        remarks == other.remarks &&
        istested == other.istested &&
        listEquality.equals(clientlist, other.clientlist) &&
        copressedStrength == other.copressedStrength &&
        expectedStrength == other.expectedStrength &&
        sample == other.sample &&
        weight == other.weight &&
        edited == other.edited &&
        docref == other.docref &&
        indexinlist == other.indexinlist &&
        load == other.load &&
        density == other.density &&
        location == other.location;
  }

  @override
  int get hashCode => const ListEquality().hash([
        cubeRef,
        gradeofConcrete,
        dateTested,
        ageDays,
        dimensions,
        slumpmm,
        datecasted,
        remarks,
        istested,
        clientlist,
        copressedStrength,
        expectedStrength,
        sample,
        weight,
        edited,
        docref,
        indexinlist,
        load,
        density,
        location
      ]);
}

CubeStruct createCubeStruct({
  int? cubeRef,
  String? gradeofConcrete,
  DateTime? dateTested,
  int? ageDays,
  String? dimensions,
  String? slumpmm,
  DateTime? datecasted,
  bool? remarks,
  bool? istested,
  double? copressedStrength,
  double? expectedStrength,
  int? sample,
  double? weight,
  EditedbyStruct? edited,
  DocumentReference? docref,
  int? indexinlist,
  double? load,
  double? density,
  String? location,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CubeStruct(
      cubeRef: cubeRef,
      gradeofConcrete: gradeofConcrete,
      dateTested: dateTested,
      ageDays: ageDays,
      dimensions: dimensions,
      slumpmm: slumpmm,
      datecasted: datecasted,
      remarks: remarks,
      istested: istested,
      copressedStrength: copressedStrength,
      expectedStrength: expectedStrength,
      sample: sample,
      weight: weight,
      edited: edited ?? (clearUnsetFields ? EditedbyStruct() : null),
      docref: docref,
      indexinlist: indexinlist,
      load: load,
      density: density,
      location: location,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CubeStruct? updateCubeStruct(
  CubeStruct? cube, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cube
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCubeStructData(
  Map<String, dynamic> firestoreData,
  CubeStruct? cube,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cube == null) {
    return;
  }
  if (cube.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && cube.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cubeData = getCubeFirestoreData(cube, forFieldValue);
  final nestedData = cubeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cube.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCubeFirestoreData(
  CubeStruct? cube, [
  bool forFieldValue = false,
]) {
  if (cube == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cube.toMap());

  // Handle nested data for "edited" field.
  addEditedbyStructData(
    firestoreData,
    cube.hasEdited() ? cube.edited : null,
    'edited',
    forFieldValue,
  );

  // Add any Firestore field values
  cube.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCubeListFirestoreData(
  List<CubeStruct>? cubes,
) =>
    cubes?.map((e) => getCubeFirestoreData(e, true)).toList() ?? [];
