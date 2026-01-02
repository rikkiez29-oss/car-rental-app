import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HCIUniRideCarRentalRecord extends FirestoreRecord {
  HCIUniRideCarRentalRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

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

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "car_segment" field.
  String? _carSegment;
  String get carSegment => _carSegment ?? '';
  bool hasCarSegment() => _carSegment != null;

  void _initializeFields() {
    _createdTime = snapshotData['created_time'] as DateTime?;
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _carSegment = snapshotData['car_segment'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('HCI-UniRideCarRental');

  static Stream<HCIUniRideCarRentalRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HCIUniRideCarRentalRecord.fromSnapshot(s));

  static Future<HCIUniRideCarRentalRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => HCIUniRideCarRentalRecord.fromSnapshot(s));

  static HCIUniRideCarRentalRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HCIUniRideCarRentalRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HCIUniRideCarRentalRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HCIUniRideCarRentalRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HCIUniRideCarRentalRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HCIUniRideCarRentalRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHCIUniRideCarRentalRecordData({
  DateTime? createdTime,
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  String? phoneNumber,
  String? carSegment,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'created_time': createdTime,
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'phone_number': phoneNumber,
      'car_segment': carSegment,
    }.withoutNulls,
  );

  return firestoreData;
}

class HCIUniRideCarRentalRecordDocumentEquality
    implements Equality<HCIUniRideCarRentalRecord> {
  const HCIUniRideCarRentalRecordDocumentEquality();

  @override
  bool equals(HCIUniRideCarRentalRecord? e1, HCIUniRideCarRentalRecord? e2) {
    return e1?.createdTime == e2?.createdTime &&
        e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.carSegment == e2?.carSegment;
  }

  @override
  int hash(HCIUniRideCarRentalRecord? e) => const ListEquality().hash([
        e?.createdTime,
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.phoneNumber,
        e?.carSegment
      ]);

  @override
  bool isValidKey(Object? o) => o is HCIUniRideCarRentalRecord;
}
