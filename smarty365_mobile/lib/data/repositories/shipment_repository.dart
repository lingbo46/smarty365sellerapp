import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/carrier.dart';
import '../models/shipment.dart';

abstract class ShipmentRepository {
  Future<List<Shipment>> search(ShipmentFilters filters);
  Future<Map<Carrier, List<String>>> serviceCatalog();
}

class MockShipmentRepository implements ShipmentRepository {
  static const _catalog = {
    Carrier.chronopost: [
      'Chronopost SML Classic',
      'Chronopost Express International SML',
      'Chrono Relais 13H SML',
      'Chrono 2Shop Retour SML',
      'Chronopost SML 13',
      'Chronopost 2Shop Europe SML',
      'Chrono 2Shop Direct SML',
    ],
    Carrier.mondialRelay: [
      'Mondial Relay SML L',
      'Mondial Relay Point Relais SML',
      'Mondial Relay Domicile Europe SML',
    ],
    Carrier.colissimo: [
      'Colissimo sans signature SML',
      'Colissimo avec signature SML',
      'Colissimo Expert International SML',
    ],
    Carrier.gls: [
      'GLS FDS TRACK SML',
      'GLS Business Parcel SML',
      'GLS EuroBusiness SML',
    ],
  };

  static final _shipments = <Shipment>[
    Shipment(
      id: 'shp_51460',
      ref: '#51460',
      trackingNumber: 'ZWLMBK7D',
      date: DateTime(2026, 6, 10),
      recipientName: 'Iodoe ROESTEL',
      recipientCity: 'jembke',
      recipientCountry: 'DE',
      senderCountry: 'FR',
      carrier: Carrier.gls,
      service: 'GLS FDS TRACK SML',
      weight: 1.59,
      status: ShipmentStatus.inTransit,
    ),
    Shipment(
      id: 'shp_51473',
      ref: '#51473',
      trackingNumber: 'XR641988713TS',
      date: DateTime(2026, 6, 11),
      recipientName: 'MAITRE LUCILE',
      recipientCity: 'Rennes',
      recipientCountry: 'FR',
      senderCountry: 'FR',
      carrier: Carrier.chronopost,
      service: 'Chrono 2Shop Direct SML',
      weight: 1.22,
      status: ShipmentStatus.ready,
    ),
    Shipment(
      id: 'shp_51409',
      ref: '#51409',
      trackingNumber: 'XR641134003TS',
      date: DateTime(2026, 6, 9),
      recipientName: 'Angelini Claire',
      recipientCity: 'Aix-les-Bains',
      recipientCountry: 'FR',
      senderCountry: 'FR',
      carrier: Carrier.chronopost,
      service: 'Chrono 2Shop Direct SML',
      weight: 0.93,
      status: ShipmentStatus.delivered,
    ),
    Shipment(
      id: 'shp_51126',
      ref: '#51126',
      trackingNumber: '72845596',
      date: DateTime(2026, 6, 11),
      recipientName: 'Demare Valerie',
      recipientCity: 'Reims',
      recipientCountry: 'FR',
      senderCountry: 'FR',
      carrier: Carrier.mondialRelay,
      service: 'Mondial Relay SML L',
      weight: 1.94,
      status: ShipmentStatus.ready,
    ),
    Shipment(
      id: 'shp_51472',
      ref: '#51472',
      trackingNumber: '6C20971492000',
      date: DateTime(2026, 6, 11),
      recipientName: 'LY Esther',
      recipientCity: 'Paris',
      recipientCountry: 'FR',
      senderCountry: 'FR',
      carrier: Carrier.colissimo,
      service: 'Colissimo avec signature SML',
      weight: 1.13,
      status: ShipmentStatus.ready,
    ),
  ];

  @override
  Future<List<Shipment>> search(ShipmentFilters filters) async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    final query = filters.keyword.trim().toLowerCase();
    return _shipments.where((shipment) {
      if (filters.status != null && shipment.status != filters.status) {
        return false;
      }
      if (filters.carrier != null && shipment.carrier != filters.carrier) {
        return false;
      }
      if (filters.service != null && shipment.service != filters.service) {
        return false;
      }
      if (filters.senderCountry != null &&
          shipment.senderCountry != filters.senderCountry) {
        return false;
      }
      if (filters.recipientCountry != null &&
          shipment.recipientCountry != filters.recipientCountry) {
        return false;
      }
      if (query.isEmpty) return true;
      return shipment.ref.toLowerCase().contains(query) ||
          shipment.trackingNumber.toLowerCase().contains(query) ||
          shipment.recipientName.toLowerCase().contains(query) ||
          shipment.recipientCity.toLowerCase().contains(query) ||
          shipment.service.toLowerCase().contains(query) ||
          shipment.carrier.label.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Future<Map<Carrier, List<String>>> serviceCatalog() async {
    return _catalog;
  }
}

final shipmentRepositoryProvider = Provider<ShipmentRepository>((ref) {
  return MockShipmentRepository();
});
