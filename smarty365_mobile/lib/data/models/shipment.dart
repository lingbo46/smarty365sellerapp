import 'carrier.dart';

enum ShipmentStatus { ready, inTransit, delivered, returned, problem }

extension ShipmentStatusX on ShipmentStatus {
  String get label => switch (this) {
    ShipmentStatus.ready => '待发货',
    ShipmentStatus.inTransit => '运输中',
    ShipmentStatus.delivered => '已签收',
    ShipmentStatus.returned => '已退回',
    ShipmentStatus.problem => '异常',
  };
}

class Shipment {
  const Shipment({
    required this.id,
    required this.ref,
    required this.trackingNumber,
    required this.date,
    required this.recipientName,
    required this.recipientCity,
    required this.recipientCountry,
    required this.senderCountry,
    required this.carrier,
    required this.service,
    required this.weight,
    required this.status,
  });

  final String id;
  final String ref;
  final String trackingNumber;
  final DateTime date;
  final String recipientName;
  final String recipientCity;
  final String recipientCountry;
  final String senderCountry;
  final Carrier carrier;
  final String service;
  final double weight;
  final ShipmentStatus status;

  String get countryPathLabel => '$senderCountry → $recipientCountry';
}

class ShipmentFilters {
  const ShipmentFilters({
    this.status,
    this.keyword = '',
    this.carrier,
    this.service,
    this.senderCountry,
    this.recipientCountry,
  });

  final ShipmentStatus? status;
  final String keyword;
  final Carrier? carrier;
  final String? service;
  final String? senderCountry;
  final String? recipientCountry;

  int get activeAdvancedCount {
    var count = 0;
    if (carrier != null) count++;
    if (service != null) count++;
    if (senderCountry != null) count++;
    if (recipientCountry != null) count++;
    return count;
  }

  ShipmentFilters copyWith({
    Object? status = _sentinel,
    String? keyword,
    Object? carrier = _sentinel,
    Object? service = _sentinel,
    Object? senderCountry = _sentinel,
    Object? recipientCountry = _sentinel,
  }) {
    return ShipmentFilters(
      status: status == _sentinel ? this.status : status as ShipmentStatus?,
      keyword: keyword ?? this.keyword,
      carrier: carrier == _sentinel ? this.carrier : carrier as Carrier?,
      service: service == _sentinel ? this.service : service as String?,
      senderCountry: senderCountry == _sentinel
          ? this.senderCountry
          : senderCountry as String?,
      recipientCountry: recipientCountry == _sentinel
          ? this.recipientCountry
          : recipientCountry as String?,
    );
  }
}

const _sentinel = Object();
