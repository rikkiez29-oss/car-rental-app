import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CarRecord extends FirestoreRecord {
  CarRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "car_name" field.
  String? _carName;
  String get carName => _carName ?? '';
  bool hasCarName() => _carName != null;

  // "segment" field.
  String? _segment;
  String get segment => _segment ?? '';
  bool hasSegment() => _segment != null;

  // "brand" field.
  String? _brand;
  String get brand => _brand ?? '';
  bool hasBrand() => _brand != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "car_image" field.
  String? _carImage;
  String get carImage => _carImage ?? '';
  bool hasCarImage() => _carImage != null;

  // "transmission" field.
  String? _transmission;
  String get transmission => _transmission ?? '';
  bool hasTransmission() => _transmission != null;

  // "seater" field.
  String? _seater;
  String get seater => _seater ?? '';
  bool hasSeater() => _seater != null;

  // "top_speed" field.
  String? _topSpeed;
  String get topSpeed => _topSpeed ?? '';
  bool hasTopSpeed() => _topSpeed != null;

  // "mileage" field.
  String? _mileage;
  String get mileage => _mileage ?? '';
  bool hasMileage() => _mileage != null;

  // "engine" field.
  String? _engine;
  String get engine => _engine ?? '';
  bool hasEngine() => _engine != null;

  // "host_name" field.
  String? _hostName;
  String get hostName => _hostName ?? '';
  bool hasHostName() => _hostName != null;

  void _initializeFields() {
    _carName = snapshotData['car_name'] as String?;
    _segment = snapshotData['segment'] as String?;
    _brand = snapshotData['brand'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _carImage = snapshotData['car_image'] as String?;
    _transmission = snapshotData['transmission'] as String?;
    _seater = snapshotData['seater'] as String?;
    _topSpeed = snapshotData['top_speed'] as String?;
    _mileage = snapshotData['mileage'] as String?;
    _engine = snapshotData['engine'] as String?;
    _hostName = snapshotData['host_name'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Car');

  static Stream<CarRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CarRecord.fromSnapshot(s));

  static Future<CarRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CarRecord.fromSnapshot(s));

  static CarRecord fromSnapshot(DocumentSnapshot snapshot) => CarRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CarRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CarRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CarRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CarRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCarRecordData({
  String? carName,
  String? segment,
  String? brand,
  double? price,
  String? carImage,
  String? transmission,
  String? seater,
  String? topSpeed,
  String? mileage,
  String? engine,
  String? hostName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'car_name': carName,
      'segment': segment,
      'brand': brand,
      'price': price,
      'car_image': carImage,
      'transmission': transmission,
      'seater': seater,
      'top_speed': topSpeed,
      'mileage': mileage,
      'engine': engine,
      'host_name': hostName,
    }.withoutNulls,
  );

  return firestoreData;
}

class CarRecordDocumentEquality implements Equality<CarRecord> {
  const CarRecordDocumentEquality();

  @override
  bool equals(CarRecord? e1, CarRecord? e2) {
    return e1?.carName == e2?.carName &&
        e1?.segment == e2?.segment &&
        e1?.brand == e2?.brand &&
        e1?.price == e2?.price &&
        e1?.carImage == e2?.carImage &&
        e1?.transmission == e2?.transmission &&
        e1?.seater == e2?.seater &&
        e1?.topSpeed == e2?.topSpeed &&
        e1?.mileage == e2?.mileage &&
        e1?.engine == e2?.engine &&
        e1?.hostName == e2?.hostName;
  }

  @override
  int hash(CarRecord? e) => const ListEquality().hash([
        e?.carName,
        e?.segment,
        e?.brand,
        e?.price,
        e?.carImage,
        e?.transmission,
        e?.seater,
        e?.topSpeed,
        e?.mileage,
        e?.engine,
        e?.hostName
      ]);

  @override
  bool isValidKey(Object? o) => o is CarRecord;
}
