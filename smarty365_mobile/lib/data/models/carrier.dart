import 'package:flutter/material.dart';

enum Carrier { chronopost, mondialRelay, colissimo, dpd, fedex, ups, gls }

extension CarrierX on Carrier {
  String get label => switch (this) {
    Carrier.chronopost => 'Chronopost',
    Carrier.mondialRelay => 'Mondial Relay',
    Carrier.colissimo => 'Colissimo',
    Carrier.dpd => 'DPD',
    Carrier.fedex => 'FedEx',
    Carrier.ups => 'UPS',
    Carrier.gls => 'GLS Europe',
  };

  String get asset => switch (this) {
    Carrier.chronopost => 'assets/images/Chronopost.png',
    Carrier.mondialRelay => 'assets/images/MR.svg',
    Carrier.colissimo => 'assets/images/colissimo.svg',
    Carrier.dpd => 'assets/images/DPD.png',
    Carrier.fedex => 'assets/images/FedEx.png',
    Carrier.ups => 'assets/images/UPS.png',
    Carrier.gls => 'assets/images/GLS.webp',
  };

  Color get color => switch (this) {
    Carrier.chronopost => const Color(0xFFE2231A),
    Carrier.mondialRelay => const Color(0xFFE2231A),
    Carrier.colissimo => const Color(0xFFFCD230),
    Carrier.dpd => const Color(0xFF8B0E1F),
    Carrier.fedex => const Color(0xFF4D148C),
    Carrier.ups => const Color(0xFF351C15),
    Carrier.gls => const Color(0xFFFFCC00),
  };
}
