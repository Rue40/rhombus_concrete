// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/grenx_main/grenx_main_util.dart';

class ReportfieldStruct extends FFFirebaseStruct {
  ReportfieldStruct({
    int? trips,
    DriverdetailsStruct? driversdetailsstuff,
    int? netweight,
    String? product,
    int? tonnage,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _trips = trips,
        _driversdetailsstuff = driversdetailsstuff,
        _netweight = netweight,
        _product = product,
        _tonnage = tonnage,
        super(firestoreUtilData);

  // "trips" field.
  int? _trips;
  int get trips => _trips ?? 0;
  set trips(int? val) => _trips = val;

  void incrementTrips(int amount) => trips = trips + amount;

  bool hasTrips() => _trips != null;

  // "driversdetailsstuff" field.
  DriverdetailsStruct? _driversdetailsstuff;
  DriverdetailsStruct get driversdetailsstuff =>
      _driversdetailsstuff ?? DriverdetailsStruct();
  set driversdetailsstuff(DriverdetailsStruct? val) =>
      _driversdetailsstuff = val;

  void updateDriversdetailsstuff(Function(DriverdetailsStruct) updateFn) {
    updateFn(_driversdetailsstuff ??= DriverdetailsStruct());
  }

  bool hasDriversdetailsstuff() => _driversdetailsstuff != null;

  // "netweight" field.
  int? _netweight;
  int get netweight => _netweight ?? 0;
  set netweight(int? val) => _netweight = val;

  void incrementNetweight(int amount) => netweight = netweight + amount;

  bool hasNetweight() => _netweight != null;

  // "product" field.
  String? _product;
  String get product => _product ?? '';
  set product(String? val) => _product = val;

  bool hasProduct() => _product != null;

  // "tonnage" field.
  int? _tonnage;
  int get tonnage => _tonnage ?? 0;
  set tonnage(int? val) => _tonnage = val;

  void incrementTonnage(int amount) => tonnage = tonnage + amount;

  bool hasTonnage() => _tonnage != null;

  static ReportfieldStruct fromMap(Map<String, dynamic> data) =>
      ReportfieldStruct(
        trips: castToType<int>(data['trips']),
        driversdetailsstuff: data['driversdetailsstuff'] is DriverdetailsStruct
            ? data['driversdetailsstuff']
            : DriverdetailsStruct.maybeFromMap(data['driversdetailsstuff']),
        netweight: castToType<int>(data['netweight']),
        product: data['product'] as String?,
        tonnage: castToType<int>(data['tonnage']),
      );

  static ReportfieldStruct? maybeFromMap(dynamic data) => data is Map
      ? ReportfieldStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'trips': _trips,
        'driversdetailsstuff': _driversdetailsstuff?.toMap(),
        'netweight': _netweight,
        'product': _product,
        'tonnage': _tonnage,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'trips': serializeParam(
          _trips,
          ParamType.int,
        ),
        'driversdetailsstuff': serializeParam(
          _driversdetailsstuff,
          ParamType.DataStruct,
        ),
        'netweight': serializeParam(
          _netweight,
          ParamType.int,
        ),
        'product': serializeParam(
          _product,
          ParamType.String,
        ),
        'tonnage': serializeParam(
          _tonnage,
          ParamType.int,
        ),
      }.withoutNulls;

  static ReportfieldStruct fromSerializableMap(Map<String, dynamic> data) =>
      ReportfieldStruct(
        trips: deserializeParam(
          data['trips'],
          ParamType.int,
          false,
        ),
        driversdetailsstuff: deserializeStructParam(
          data['driversdetailsstuff'],
          ParamType.DataStruct,
          false,
          structBuilder: DriverdetailsStruct.fromSerializableMap,
        ),
        netweight: deserializeParam(
          data['netweight'],
          ParamType.int,
          false,
        ),
        product: deserializeParam(
          data['product'],
          ParamType.String,
          false,
        ),
        tonnage: deserializeParam(
          data['tonnage'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ReportfieldStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReportfieldStruct &&
        trips == other.trips &&
        driversdetailsstuff == other.driversdetailsstuff &&
        netweight == other.netweight &&
        product == other.product &&
        tonnage == other.tonnage;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([trips, driversdetailsstuff, netweight, product, tonnage]);
}

ReportfieldStruct createReportfieldStruct({
  int? trips,
  DriverdetailsStruct? driversdetailsstuff,
  int? netweight,
  String? product,
  int? tonnage,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ReportfieldStruct(
      trips: trips,
      driversdetailsstuff: driversdetailsstuff ??
          (clearUnsetFields ? DriverdetailsStruct() : null),
      netweight: netweight,
      product: product,
      tonnage: tonnage,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ReportfieldStruct? updateReportfieldStruct(
  ReportfieldStruct? reportfield, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    reportfield
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addReportfieldStructData(
  Map<String, dynamic> firestoreData,
  ReportfieldStruct? reportfield,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (reportfield == null) {
    return;
  }
  if (reportfield.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && reportfield.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final reportfieldData =
      getReportfieldFirestoreData(reportfield, forFieldValue);
  final nestedData =
      reportfieldData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = reportfield.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getReportfieldFirestoreData(
  ReportfieldStruct? reportfield, [
  bool forFieldValue = false,
]) {
  if (reportfield == null) {
    return {};
  }
  final firestoreData = mapToFirestore(reportfield.toMap());

  // Handle nested data for "driversdetailsstuff" field.
  addDriverdetailsStructData(
    firestoreData,
    reportfield.hasDriversdetailsstuff()
        ? reportfield.driversdetailsstuff
        : null,
    'driversdetailsstuff',
    forFieldValue,
  );

  // Add any Firestore field values
  reportfield.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getReportfieldListFirestoreData(
  List<ReportfieldStruct>? reportfields,
) =>
    reportfields?.map((e) => getReportfieldFirestoreData(e, true)).toList() ??
    [];
