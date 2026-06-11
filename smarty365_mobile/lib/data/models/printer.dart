enum PrinterConnection { wifi, bluetooth, system }

extension PrinterConnectionX on PrinterConnection {
  String get label => switch (this) {
    PrinterConnection.wifi => 'Wi-Fi',
    PrinterConnection.bluetooth => 'Bluetooth',
    PrinterConnection.system => 'AirPrint / 系统打印',
  };
}

class PrinterDevice {
  const PrinterDevice({
    required this.id,
    required this.name,
    required this.model,
    required this.paperSize,
    required this.connection,
    required this.online,
    required this.isDefault,
  });

  final String id;
  final String name;
  final String model;
  final String paperSize;
  final PrinterConnection connection;
  final bool online;
  final bool isDefault;

  PrinterDevice copyWith({bool? online, bool? isDefault, String? paperSize}) {
    return PrinterDevice(
      id: id,
      name: name,
      model: model,
      paperSize: paperSize ?? this.paperSize,
      connection: connection,
      online: online ?? this.online,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
