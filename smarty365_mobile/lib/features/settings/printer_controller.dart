import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/printer.dart';
import '../../data/repositories/printer_repository.dart';

class PrinterState {
  const PrinterState({
    required this.printers,
    this.loading = false,
    this.autoPrintAfterScan = true,
    this.smartRouting = true,
    this.defaultCopies = 1,
    this.defaultPaper = '4×6 in',
  });

  const PrinterState.initial()
    : printers = const [],
      loading = true,
      autoPrintAfterScan = true,
      smartRouting = true,
      defaultCopies = 1,
      defaultPaper = '4×6 in';

  final List<PrinterDevice> printers;
  final bool loading;
  final bool autoPrintAfterScan;
  final bool smartRouting;
  final int defaultCopies;
  final String defaultPaper;

  PrinterDevice? get defaultPrinter {
    for (final printer in printers) {
      if (printer.isDefault) return printer;
    }
    return printers.firstOrNull;
  }

  PrinterState copyWith({
    List<PrinterDevice>? printers,
    bool? loading,
    bool? autoPrintAfterScan,
    bool? smartRouting,
    int? defaultCopies,
    String? defaultPaper,
  }) {
    return PrinterState(
      printers: printers ?? this.printers,
      loading: loading ?? this.loading,
      autoPrintAfterScan: autoPrintAfterScan ?? this.autoPrintAfterScan,
      smartRouting: smartRouting ?? this.smartRouting,
      defaultCopies: defaultCopies ?? this.defaultCopies,
      defaultPaper: defaultPaper ?? this.defaultPaper,
    );
  }
}

class PrinterController extends Notifier<PrinterState> {
  late final PrinterRepository _repository;
  bool _loadStarted = false;

  @override
  PrinterState build() {
    _repository = ref.watch(printerRepositoryProvider);
    if (!_loadStarted) {
      _loadStarted = true;
      Future.microtask(load);
    }
    return const PrinterState.initial();
  }

  Future<void> load() async {
    final printers = await _repository.listPrinters();
    state = state.copyWith(printers: printers, loading: false);
  }

  Future<void> printTestPage(String printerId) {
    return _repository.printTestPage(printerId);
  }

  void setDefault(String id) {
    state = state.copyWith(
      printers: [
        for (final printer in state.printers)
          printer.copyWith(isDefault: printer.id == id),
      ],
    );
  }

  void setAutoPrintAfterScan(bool value) {
    state = state.copyWith(autoPrintAfterScan: value);
  }

  void setSmartRouting(bool value) {
    state = state.copyWith(smartRouting: value);
  }

  void setDefaultPaper(String value) {
    state = state.copyWith(defaultPaper: value);
  }

  void setDefaultCopies(int value) {
    state = state.copyWith(defaultCopies: value);
  }
}

final printerControllerProvider =
    NotifierProvider<PrinterController, PrinterState>(PrinterController.new);
