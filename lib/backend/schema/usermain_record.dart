import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/grenx_main/grenx_main_util.dart';

class UsermainRecord extends FirestoreRecord {
  UsermainRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "password" field.
  String? _password;
  String get password => _password ?? '';
  bool hasPassword() => _password != null;

  // "role" field.
  int? _role;
  int get role => _role ?? 0;
  bool hasRole() => _role != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "department" field.
  String? _department;
  String get department => _department ?? '';
  bool hasDepartment() => _department != null;

  // "employeeNo" field.
  String? _employeeNo;
  String get employeeNo => _employeeNo ?? '';
  bool hasEmployeeNo() => _employeeNo != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _password = snapshotData['password'] as String?;
    _role = castToType<int>(snapshotData['role']);
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _department = snapshotData['department'] as String?;
    _employeeNo = snapshotData['employeeNo'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('usermain');

  static Stream<UsermainRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsermainRecord.fromSnapshot(s));

  static Future<UsermainRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsermainRecord.fromSnapshot(s));

  static UsermainRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UsermainRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsermainRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsermainRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsermainRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsermainRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsermainRecordData({
  String? email,
  String? password,
  int? role,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? department,
  String? employeeNo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'password': password,
      'role': role,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'department': department,
      'employeeNo': employeeNo,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsermainRecordDocumentEquality implements Equality<UsermainRecord> {
  const UsermainRecordDocumentEquality();

  @override
  bool equals(UsermainRecord? e1, UsermainRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.password == e2?.password &&
        e1?.role == e2?.role &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.department == e2?.department &&
        e1?.employeeNo == e2?.employeeNo;
  }

  @override
  int hash(UsermainRecord? e) => const ListEquality().hash([
        e?.email,
        e?.password,
        e?.role,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.department,
        e?.employeeNo
      ]);

  @override
  bool isValidKey(Object? o) => o is UsermainRecord;
}
