import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/carrier.dart';
import '../../data/models/shipment.dart';
import '../../data/repositories/shipment_repository.dart';

class ShipmentState {
  const ShipmentState({
    required this.filters,
    required this.shipments,
    required this.serviceCatalog,
    this.loading = false,
  });

  const ShipmentState.initial()
    : filters = const ShipmentFilters(),
      shipments = const [],
      serviceCatalog = const {},
      loading = true;

  final ShipmentFilters filters;
  final List<Shipment> shipments;
  final Map<Carrier, List<String>> serviceCatalog;
  final bool loading;

  ShipmentState copyWith({
    ShipmentFilters? filters,
    List<Shipment>? shipments,
    Map<Carrier, List<String>>? serviceCatalog,
    bool? loading,
  }) {
    return ShipmentState(
      filters: filters ?? this.filters,
      shipments: shipments ?? this.shipments,
      serviceCatalog: serviceCatalog ?? this.serviceCatalog,
      loading: loading ?? this.loading,
    );
  }
}

class ShipmentController extends Notifier<ShipmentState> {
  late final ShipmentRepository _repository;
  bool _loadStarted = false;

  @override
  ShipmentState build() {
    _repository = ref.watch(shipmentRepositoryProvider);
    if (!_loadStarted) {
      _loadStarted = true;
      Future.microtask(load);
    }
    return const ShipmentState.initial();
  }

  Future<void> load() async {
    state = state.copyWith(loading: true);
    final catalog = await _repository.serviceCatalog();
    final shipments = await _repository.search(state.filters);
    state = state.copyWith(
      loading: false,
      serviceCatalog: catalog,
      shipments: shipments,
    );
  }

  Future<void> updateFilters(ShipmentFilters filters) async {
    state = state.copyWith(filters: filters, loading: true);
    final shipments = await _repository.search(filters);
    state = state.copyWith(shipments: shipments, loading: false);
  }

  Future<void> setKeyword(String keyword) {
    return updateFilters(state.filters.copyWith(keyword: keyword));
  }

  Future<void> setStatus(ShipmentStatus? status) {
    return updateFilters(state.filters.copyWith(status: status));
  }

  Future<void> clearAdvanced() {
    return updateFilters(
      state.filters.copyWith(
        carrier: null,
        service: null,
        senderCountry: null,
        recipientCountry: null,
      ),
    );
  }
}

final shipmentControllerProvider =
    NotifierProvider<ShipmentController, ShipmentState>(ShipmentController.new);
