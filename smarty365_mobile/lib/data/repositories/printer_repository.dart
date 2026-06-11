import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/printer.dart';

abstract class PrinterRepository {
  Future<List<PrinterDevice>> listPrinters();
  Future<void> printTestPage(String printerId);
}

class MockPrinterRepository implements PrinterRepository {
  @override
  Future<List<PrinterDevice>> listPrinters() async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    return const [
      PrinterDevice(
        id: 'brother-ql',
        name: 'Brother QL-820NWB',
        model: 'Label printer',
        paperSize: '4×6 in',
        connection: PrinterConnection.wifi,
        online: true,
        isDefault: true,
      ),
      PrinterDevice(
        id: 'hp-m404',
        name: 'HP LaserJet Pro M404',
        model: 'Office printer',
        paperSize: 'A4',
        connection: PrinterConnection.system,
        online: false,
        isDefault: false,
      ),
      PrinterDevice(
        id: 'phomemo-m08f',
        name: 'Phomemo M08F',
        model: 'Pocket printer',
        paperSize: 'A6',
        connection: PrinterConnection.bluetooth,
        online: true,
        isDefault: false,
      ),
    ];
  }

  @override
  Future<void> printTestPage(String printerId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }
}

final printerRepositoryProvider = Provider<PrinterRepository>((ref) {
  return MockPrinterRepository();
});
